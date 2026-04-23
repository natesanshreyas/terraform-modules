# module: s3

Provisions an **AWS S3 Bucket** with versioning, server-side encryption, lifecycle rules, and public access blocking.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `bucket` | `string` | Globally unique bucket name. Lowercase, alphanumeric, hyphens. 3-63 chars. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `versioning_enabled` | `bool` | `false` | Enable object versioning. Recommended for prod. |
| `sse_algorithm` | `string` | `"AES256"` | Server-side encryption algorithm. Valid: `AES256` (SSE-S3), `aws:kms` (SSE-KMS). |
| `kms_key_id` | `string` | `null` | KMS key ARN/ID. Required when `sse_algorithm = "aws:kms"`. |
| `block_public_acls` | `bool` | `true` | Block public ACLs. Keep `true` unless intentionally public. |
| `block_public_policy` | `bool` | `true` | Block public bucket policies. |
| `ignore_public_acls` | `bool` | `true` | Ignore public ACLs. |
| `restrict_public_buckets` | `bool` | `true` | Restrict public bucket access. |
| `lifecycle_rules` | `list(object)` | `[]` | Lifecycle rules. Each: `{ id, enabled, expiration_days, noncurrent_expiration_days }`. |
| `force_destroy` | `bool` | `false` | Allow destroy even when bucket is non-empty. Keep `false` for prod. |
| `tags` | `map(string)` | `{}` | Tags. Always include `cost_center`, `ticket_id`, `environment`. |

## Outputs

| Name | Description |
|------|-------------|
| `id` | Bucket name (same as `bucket`). |
| `arn` | Bucket ARN. |
| `bucket_regional_domain_name` | Regional domain name for use in CloudFront origins. |

## Usage

```hcl
module "s3_bucket" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/s3?ref=<sha>"

  bucket              = "analytics-etl-output-prod-123456"
  versioning_enabled  = true
  sse_algorithm       = "aws:kms"
  kms_key_id          = aws_kms_key.s3.arn

  lifecycle_rules = [
    {
      id                          = "expire-old-exports"
      enabled                     = true
      expiration_days             = 90
      noncurrent_expiration_days  = 30
    }
  ]

  tags = {
    cost_center = "data-eng"
    ticket_id   = "RITM0041293"
    environment = "prod"
  }
}
```

## Notes

- Bucket names are globally unique across all AWS accounts and regions.
- Naming convention: `{application}-{purpose}-{environment}-{account_id_suffix}`.
- All four public access block settings should be `true` unless the bucket serves static websites.
- Enable versioning for any bucket holding critical data.

## Provider Requirements

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
```
