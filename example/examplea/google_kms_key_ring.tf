resource "google_kms_key_ring" "workflows" {
  name     = "workflows-keyring"
  location = "europe-west2"
}