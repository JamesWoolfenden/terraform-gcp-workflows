# terraform-gcp-workflows

[![Build Status](https://github.com/JamesWoolfenden/terraform-gcp-workflows/workflows/Verify/badge.svg?branch=master)](https://github.com/JamesWoolfenden/terraform-gcp-workflows/actions)
[![Latest Release](https://img.shields.io/github/release/JamesWoolfenden/terraform-gcp-workflows.svg)](https://github.com/JamesWoolfenden/terraform-gcp-workflows/releases/latest)
[![GitHub tag (latest SemVer)](https://img.shields.io/github/tag/JamesWoolfenden/terraform-gcp-workflows.svg?label=latest)](https://github.com/JamesWoolfenden/terraform-gcp-workflows/releases/latest)
![Terraform Version](https://img.shields.io/badge/tf-%3E%3D1.5.0-blue.svg)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

Terraform module for Cloud Workflows. Exercises holden's `policies/gcp/workflows` policy set (`HLD_GCP_267`-`270`): explicit non-default service account, CMEK encryption with a working service-agent key grant, step-call logging, labels, and description.

## Usage

Add **module.workflows.tf** to your code:-

```terraform
module "workflows" {
  source          = "jameswoolfenden/workflows/gcp"
  name            = "example-workflow"
  region          = "europe-west2"
  service_account = google_service_account.workflow.id
  crypto_key_name = google_kms_crypto_key.workflows.id
  source_contents = <<-EOT
  - returnResult:
      return: "hello"
  EOT
}
```

See [example/examplea](example/examplea) for a complete working example, including the KMS key ring/key and the service-agent IAM grant CMEK requires.

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | n/a |
| <a name="provider_google-beta"></a> [google-beta](#provider\_google-beta) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google-beta_google_project_service_identity.workflows](https://registry.terraform.io/providers/hashicorp/google-beta/latest/docs/resources/google_project_service_identity) | resource |
| [google_kms_crypto_key_iam_member.workflow_service_agent](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/kms_crypto_key_iam_member) | resource |
| [google_workflows_workflow.main](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/workflows_workflow) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_call_log_level"></a> [call\_log\_level](#input\_call\_log\_level) | Level of call logging to apply to the workflow (LOG\_ALL\_CALLS or LOG\_ERRORS\_ONLY; LOG\_NONE is disallowed by HLD\_GCP\_269) | `string` | `"LOG_ALL_CALLS"` | no |
| <a name="input_crypto_key_name"></a> [crypto\_key\_name](#input\_crypto\_key\_name) | KMS crypto key used to encrypt workflow definition and execution data | `string` | n/a | yes |
| <a name="input_description"></a> [description](#input\_description) | Human-readable description of what the workflow does | `string` | n/a | yes |
| <a name="input_labels"></a> [labels](#input\_labels) | Labels to apply to the workflow, for cost allocation and ownership tracking | `map(string)` | `{}` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the workflow | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | Region to deploy the workflow in | `string` | `"europe-west2"` | no |
| <a name="input_service_account"></a> [service\_account](#input\_service\_account) | The google\_service\_account resource the workflow executes as; must not be the default Compute Engine SA | `string` | n/a | yes |
| <a name="input_source_contents"></a> [source\_contents](#input\_source\_contents) | Workflow definition (YAML or JSON) describing the steps | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | ID of the workflow |
| <a name="output_name"></a> [name](#output\_name) | Name of the workflow |
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->

## Role and Permissions

<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang
# apply role
resource "google_project_iam_custom_role" "terraform_pike" {
  project     = "pike-477416"
  role_id     = "terraform_pike"
  title       = "terraform_pike"
  description = "A user with least privileges"
  permissions = [
    "cloudkms.cryptoKeys.getIamPolicy",
    "cloudkms.cryptoKeys.setIamPolicy",
    "workflows.operations.get",
    "workflows.workflows.create",
    "workflows.workflows.delete",
    "workflows.workflows.get",
    "workflows.workflows.update"
  ]
}

# plan role
resource "google_project_iam_custom_role" "terraform_pike_plan" {
  project     = "pike-477416"
  role_id     = "terraform_pike_plan"
  title       = "terraform_pike_plan"
  description = "A user with least privileges"
  permissions = [
    "cloudkms.cryptoKeys.getIamPolicy",
    "workflows.operations.get",
    "workflows.workflows.get"
  ]
}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->

## Help

**Got a question?**

File a GitHub [issue](https://github.com/jameswoolfenden/terraform-gcp-workflows/issues).

## Contributing

### Bug Reports & Feature Requests

Please use the [issue tracker](https://github.com/jameswoolfenden/terraform-gcp-workflows/issues) to report any bugs or file feature requests.

## Copyrights

Copyright © 2026 James Woolfenden

## License

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

See [LICENSE](LICENSE) for full details.

Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements. See the NOTICE file
distributed with this work for additional information
regarding copyright ownership. The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License. You may obtain a copy of the License at

<https://www.apache.org/licenses/LICENSE-2.0>

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied. See the License for the
specific language governing permissions and limitations
under the License.

### Contributors

[![James Woolfenden][jameswoolfenden_avatar]][jameswoolfenden_homepage]<br/>[James Woolfenden][jameswoolfenden_homepage]

[jameswoolfenden_homepage]: https://github.com/jameswoolfenden
[jameswoolfenden_avatar]: https://github.com/jameswoolfenden.png?size=150
