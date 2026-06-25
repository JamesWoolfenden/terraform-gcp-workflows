# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
module "workflows" {
  source          = "../../"
  name            = "example-workflow"
  region          = "europe-west2"
  service_account = google_service_account.workflow.id
  crypto_key_name = google_kms_crypto_key.workflows.id
  source_contents = <<-EOT
  - getCurrentTime:
      call: http.get
      args:
        url: https://www.googleapis.com/customsearch/v1
      result: currentTime
  - returnResult:
      return: $${currentTime}
  EOT
}