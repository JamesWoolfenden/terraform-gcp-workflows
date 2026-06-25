resource "google_kms_crypto_key" "workflows" {
  name     = "workflows-key"
  key_ring = google_kms_key_ring.workflows.id

  lifecycle {
    prevent_destroy = true
  }
}