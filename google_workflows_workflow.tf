resource "google_project_service_identity" "workflows" {
  provider = google-beta
  service  = "workflows.googleapis.com"
}

resource "google_kms_crypto_key_iam_member" "workflow_service_agent" {
  crypto_key_id = var.crypto_key_name
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:${google_project_service_identity.workflows.email}"
}

resource "google_workflows_workflow" "main" {
  name            = var.name
  region          = var.region
  description     = var.description
  source_contents = var.source_contents
  service_account = var.service_account
  crypto_key_name = var.crypto_key_name
  call_log_level  = var.call_log_level
  labels          = var.labels

  depends_on = [google_kms_crypto_key_iam_member.workflow_service_agent]
}
