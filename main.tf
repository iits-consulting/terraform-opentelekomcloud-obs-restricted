locals {
  create_kms_key = var.enable_sse && var.create_kms_key
  kms_key_id     = local.create_kms_key ? opentelekomcloud_kms_key_v1.bucket_kms_key[0].id : var.kms_key_id
}

resource "random_id" "bucket_kms_key_id" {
  count       = local.create_kms_key ? 1 : 0
  byte_length = 4
}

resource "opentelekomcloud_kms_key_v1" "bucket_kms_key" {
  count             = local.create_kms_key ? 1 : 0
  key_alias         = "${var.bucket_name}-key-${random_id.bucket_kms_key_id[0].hex}"
  key_description   = "${var.bucket_name} encryption key"
  pending_days      = 7
  is_enabled        = "true"
  tags              = var.tags
  rotation_enabled  = var.kms_key_rotation_interval != null
  rotation_interval = var.kms_key_rotation_interval
}

resource "opentelekomcloud_obs_bucket" "bucket" {
  bucket        = var.bucket_name
  acl           = "private"
  versioning    = var.enable_versioning
  force_destroy = var.force_destroy
  dynamic "server_side_encryption" {
    for_each = var.enable_sse ? [1] : []
    content {
      algorithm      = "kms"
      kms_key_id     = local.kms_key_id
      kms_project_id = var.kms_key_project_id
    }
  }
  tags = var.tags

  dynamic "worm_policy" {
    for_each = var.worm_policy != null ? [1] : []
    content {
      years = var.worm_policy.years
      days  = var.worm_policy.days
    }
  }

  dynamic "lifecycle_rule" {
    for_each = var.lifecycle_rules
    content {
      name    = lifecycle_rule.value.name
      enabled = lifecycle_rule.value.enabled
      prefix  = lifecycle_rule.value.prefix

      dynamic "tag" {
        for_each = lifecycle_rule.value.tags != null ? lifecycle_rule.value.tags : []
        content {
          key   = tag.value.key
          value = tag.value.value
        }
      }

      dynamic "expiration" {
        for_each = lifecycle_rule.value.expiration != null ? [lifecycle_rule.value.expiration] : []
        content {
          days = expiration.value.days
        }
      }

      dynamic "transition" {
        for_each = lifecycle_rule.value.transitions != null ? lifecycle_rule.value.transitions : []
        content {
          days          = transition.value.days
          storage_class = transition.value.storage_class
        }
      }

      dynamic "noncurrent_version_expiration" {
        for_each = lifecycle_rule.value.noncurrent_version_expiration != null ? [lifecycle_rule.value.noncurrent_version_expiration] : []
        content {
          days = noncurrent_version_expiration.value.days
        }
      }

      dynamic "noncurrent_version_transition" {
        for_each = lifecycle_rule.value.noncurrent_version_transitions != null ? lifecycle_rule.value.noncurrent_version_transitions : []
        content {
          days          = noncurrent_version_transition.value.days
          storage_class = noncurrent_version_transition.value.storage_class
        }
      }

      dynamic "abort_incomplete_multipart_upload" {
        for_each = lifecycle_rule.value.abort_incomplete_multipart_upload != null ? [lifecycle_rule.value.abort_incomplete_multipart_upload] : []
        content {
          days = abort_incomplete_multipart_upload.value.days
        }
      }
    }
  }
}

