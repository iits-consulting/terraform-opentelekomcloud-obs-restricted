## Restricted OBS Bucket

This modules creates an OBS Bucket with optional KMS SSE default encryption and user that able to access to it.

> **Note**  
> Please remember that OBS and KMS work only on top level projects (eu-de or eu-nl) !!!

### Usage example

```hcl
provider "opentelekomcloud" {
  alias       = "top_level_project"
  max_retries = 100
  auth_url    = "https://iam.eu-de.otc.t-systems.com/v3"
  tenant_name = "eu-de"
  region      = "eu-de"
}

module "obs_restricted_eu_de" {
  source      = "iits-consulting/obs_restricted/opentelekomcloud"

  bucket_name = var.bucket_name
  providers = {
    opentelekomcloud = opentelekomcloud.top_level_project
  }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.7 |
| <a name="requirement_errorcheck"></a> [errorcheck](#requirement\_errorcheck) | 3.0.3 |
| <a name="requirement_opentelekomcloud"></a> [opentelekomcloud](#requirement\_opentelekomcloud) | ~> 1.36, >=1.36.48 |
| <a name="requirement_random"></a> [random](#requirement\_random) | ~> 3.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_errorcheck"></a> [errorcheck](#provider\_errorcheck) | 3.0.3 |
| <a name="provider_opentelekomcloud"></a> [opentelekomcloud](#provider\_opentelekomcloud) | ~> 1.36, >=1.36.48 |
| <a name="provider_random"></a> [random](#provider\_random) | ~> 3.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [errorcheck_is_valid.provider_project_constraint](https://registry.terraform.io/providers/iits-consulting/errorcheck/3.0.3/docs/resources/is_valid) | resource |
| [opentelekomcloud_identity_credential_v3.user_aksk](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_credential_v3) | resource |
| [opentelekomcloud_identity_group_membership_v3.user_to_obsgroup](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_group_membership_v3) | resource |
| [opentelekomcloud_identity_group_v3.obs_group](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_group_v3) | resource |
| [opentelekomcloud_identity_role_assignment_v3.kms_adm_to_obs_group](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_role_assignment_v3) | resource |
| [opentelekomcloud_identity_role_assignment_v3.kms_adm_to_obs_group_region](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_role_assignment_v3) | resource |
| [opentelekomcloud_identity_role_assignment_v3.obs_role_to_obs_group](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_role_assignment_v3) | resource |
| [opentelekomcloud_identity_role_v3.bucket_access](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_role_v3) | resource |
| [opentelekomcloud_identity_role_v3.kms_access](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_role_v3) | resource |
| [opentelekomcloud_identity_user_v3.user](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/identity_user_v3) | resource |
| [opentelekomcloud_kms_key_v1.bucket_kms_key](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/kms_key_v1) | resource |
| [opentelekomcloud_obs_bucket.bucket](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/resources/obs_bucket) | resource |
| [random_id.bucket_kms_key_id](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/id) | resource |
| [opentelekomcloud_identity_project_v3.current](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/data-sources/identity_project_v3) | data source |
| [opentelekomcloud_identity_project_v3.obs_project](https://registry.terraform.io/providers/opentelekomcloud/opentelekomcloud/latest/docs/data-sources/identity_project_v3) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | Bucket name. Make sure the provider for this module has tennant\_name=<region> set | `string` | n/a | yes |
| <a name="input_create_kms_key"></a> [create\_kms\_key](#input\_create\_kms\_key) | Create a KMS key for the bucket. Set to false and give kms\_key\_id to encrypt with an existing key. Has no effect if enable\_sse is false. (default: true) | `bool` | `true` | no |
| <a name="input_enable_sse"></a> [enable\_sse](#input\_enable\_sse) | Enable KMS server side encryption for buckets. Default: true | `bool` | `true` | no |
| <a name="input_enable_versioning"></a> [enable\_versioning](#input\_enable\_versioning) | Disable the versioning for the bucket. Default: true | `bool` | `true` | no |
| <a name="input_force_destroy"></a> [force\_destroy](#input\_force\_destroy) | Destroy all objects from the bucket so that the bucket can be destroyed without error. | `bool` | `false` | no |
| <a name="input_kms_key_id"></a> [kms\_key\_id](#input\_kms\_key\_id) | ID of an existing KMS key to encrypt the bucket with. Used when create\_kms\_key is false. Has no effect if enable\_sse is false. (default: null) | `string` | `null` | no |
| <a name="input_kms_key_project_id"></a> [kms\_key\_project\_id](#input\_kms\_key\_project\_id) | ID of the project that holds kms\_key\_id, when it is not the provider's project. Needed for services that write from another project, e.g. LTS log transfers. (default: null) | `string` | `null` | no |
| <a name="input_kms_key_rotation_interval"></a> [kms\_key\_rotation\_interval](#input\_kms\_key\_rotation\_interval) | Rotation interval in days (30-365) for the KMS key created by this module. Setting a value enables automatic key rotation. null turns rotation off, also on a key where it was enabled outside of Terraform. Has no effect if enable\_sse is false. (default: null) | `number` | `null` | no |
| <a name="input_lifecycle_rules"></a> [lifecycle\_rules](#input\_lifecycle\_rules) | Lifecycle rules for the bucket. Default: null | <pre>list(object({<br/>    name    = string<br/>    enabled = bool<br/>    prefix  = optional(string)<br/>    tags = optional(list(object({<br/>      key   = string<br/>      value = string<br/>    })))<br/>    expiration = optional(object({<br/>      days = number<br/>    }))<br/>    transitions = optional(list(object({<br/>      days          = number<br/>      storage_class = string<br/>    })))<br/>    noncurrent_version_expiration = optional(object({<br/>      days = number<br/>    }))<br/>    noncurrent_version_transitions = optional(list(object({<br/>      days          = number<br/>      storage_class = string<br/>    })))<br/>    abort_incomplete_multipart_upload = optional(object({<br/>      days = number<br/>    }))<br/>  }))</pre> | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `map(string)` | `null` | no |
| <a name="input_worm_policy"></a> [worm\_policy](#input\_worm\_policy) | [Optional] Enables and sets number of years OR days for the WORM policy retention period. Only one can be set, not both. | <pre>object({<br/>    years = optional(number)<br/>    days  = optional(number)<br/>  })</pre> | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket_access_key"></a> [bucket\_access\_key](#output\_bucket\_access\_key) | OBS bucket access key for the created user. Can only access to the specific bucket and the specific KMS key used for bucket encryption. |
| <a name="output_bucket_name"></a> [bucket\_name](#output\_bucket\_name) | OBS bucket name passthrough with dependency chain. |
| <a name="output_bucket_secret_key"></a> [bucket\_secret\_key](#output\_bucket\_secret\_key) | OBS bucket secret key for the created user. Can only access to the specific bucket and the specific KMS key used for bucket encryption. |
| <a name="output_bucket_user_id"></a> [bucket\_user\_id](#output\_bucket\_user\_id) | ID of the IAM user of the bucket, e.g. as grantee of a KMS grant on a key in another project. |
<!-- END_TF_DOCS -->
