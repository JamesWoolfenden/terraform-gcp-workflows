resource "google_service_account" "workflow" {
  account_id   = "workflow-runner"
  display_name = "Dedicated SA for Cloud Workflows execution"
}
