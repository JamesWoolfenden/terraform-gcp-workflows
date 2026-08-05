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

  validation {
    condition     = length(trimspace(var.region)) > 0
    error_message = "var.region must be a non-empty string"
  }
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
  type = string
  description = "The google_service_account resource the workflow executes as; must not be the default Compute Engine SA"

  validation {
    condition     = length(trimspace(var.service_account)) > 0 && !can(regex("(-compute@developer|@appspot)\\.gserviceaccount\\.com$", var.service_account))
    error_message = "var.service_account must be a non-empty service account and must not be a default GCP service account (Compute Engine or App Engine)"
  }
}

variable "crypto_key_name" {
  type        = string
  description = "KMS crypto key used to encrypt workflow definition and execution data"
  sensitive   = true
  validation {
    condition     = length(trimspace(var.crypto_key_name)) > 0
    error_message = "var.crypto_key_name must be a non-empty string"
  }

  validation {
    condition     = can(regex("/locations/${var.region}/", var.crypto_key_name))
    error_message = "var.crypto_key_name must be a KMS key in the same location as var.region — Cloud Workflows CMEK requires the key and the workflow to be in the same region"
  }
}

variable "description" {
  type        = string
  description = "Human-readable description of what the workflow does"
  default     = null

  validation {
    condition     = var.description == null || length(trimspace(var.description)) > 0
    error_message = "var.description must not be an empty string when set"
  }
}

variable "call_log_level" {
  type        = string
  description = "Level of call logging to apply to the workflow (LOG_ALL_CALLS or LOG_ERRORS_ONLY; LOG_NONE is disallowed by HLD_GCP_269)"
  default     = "LOG_ALL_CALLS"

  validation {
    condition     = contains(["LOG_ALL_CALLS", "LOG_ERRORS_ONLY"], var.call_log_level)
    error_message = "var.call_log_level must be one of LOG_ALL_CALLS or LOG_ERRORS_ONLY"
  }
}

variable "labels" {
  type        = map(string)
  description = "Labels to apply to the workflow, for cost allocation and ownership tracking"
  default     = {}

  validation {
    condition     = alltrue([for k, v in var.labels : can(regex("^[a-z0-9_-]{1,63}$", k)) && can(regex("^[a-z0-9_-]{0,63}$", v))])
    error_message = "var.labels keys and values must be lowercase alphanumerics, underscores, or hyphens, 1-63 characters (GCP label constraints)"
  }
}