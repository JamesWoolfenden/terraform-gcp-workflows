resource "google_workflows_workflow" "main" {
  name            = var.name
  region          = var.region
  source_contents = var.source_contents
  service_account = var.service_account
  crypto_key_name = var.crypto_key_name
  call_log_level  = "LOG_ALL_CALLS"
}