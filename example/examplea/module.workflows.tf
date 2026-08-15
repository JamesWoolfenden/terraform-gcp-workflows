# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
# holden:ignore:HLD_TF_065
module "workflows" {
  source          = "../../"
  name            = "example-workflow"
  region          = local.region
  description     = "Example workflow that fetches the current weather for a given city"
  service_account = google_service_account.workflow.id
  crypto_key_name = google_kms_crypto_key.workflows.id
  source_contents = <<-EOT
  - init:
      assign:
        - city: "London"
        - latitude: 51.5074
        - longitude: -0.1278
  - getWeather:
      try:
        call: http.get
        args:
          url: https://api.open-meteo.com/v1/forecast
          query:
            latitude: $${latitude}
            longitude: $${longitude}
            current_weather: true
        result: weatherResponse
      retry: $${http.default_retry}
      except:
        as: e
        steps:
          - logError:
              call: sys.log
              args:
                text: $${"weather lookup failed: " + e.message}
                severity: ERROR
          - failWorkflow:
              raise: $${e}
  - checkTemperature:
      switch:
        - condition: $${weatherResponse.body.current_weather.temperature > 20}
          next: warm
      next: mild
  - warm:
      assign:
        - summary: $${city + " is warm today"}
      next: returnResult
  - mild:
      assign:
        - summary: $${city + " is mild today"}
      next: returnResult
  - returnResult:
      return: $${summary}
  EOT
}
