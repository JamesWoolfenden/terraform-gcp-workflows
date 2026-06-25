variable "name" {
  type        = string
  description = "Name of the workflow"

  validation {
    condition     = length(trimspace(var.name)) > 0
    error_message = "var.name must be a non-empty string"
  }
}

variable "region" {
  type        = string
  description = "Region to deploy the workflow in"
  default     = "europe-west2"
}

variable "source_contents" {
  type        = string
  description = "Workflow definition (YAML or JSON) describing the steps"

  validation {
    condition     = length(trimspace(var.source_contents)) > 0
    error_message = "var.source_contents must be a non-empty string"
  }
}

variable "service_account" {
  type        = string
  description = "Fully-qualified ID of the service account the workflow executes as; must not be the default Compute Engine SA"

  validation {
    condition     = length(trimspace(var.service_account)) > 0
    error_message = "var.service_account must be a non-empty string"
  }
}

variable "crypto_key_name" {
  type        = string
  description = "KMS crypto key used to encrypt workflow definition and execution data"

  validation {
    condition     = length(trimspace(var.crypto_key_name)) > 0
    error_message = "var.crypto_key_name must be a non-empty string"
  }
}