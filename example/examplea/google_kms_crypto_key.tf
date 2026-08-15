resource "google_kms_crypto_key" "workflows" {
  name            = "workflows-key"
  key_ring        = google_kms_key_ring.workflows.id
  rotation_period = "2592000s"

  lifecycle {
    prevent_destroy = true
  }
}
