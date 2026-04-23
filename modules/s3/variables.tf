variable "bucket" {
  description = "Globally unique bucket name. Lowercase, alphanumeric, hyphens. 3-63 chars."
  type        = string
}

variable "versioning_enabled" {
  description = "Enable object versioning."
  type        = bool
  default     = false
}

variable "sse_algorithm" {
  description = "Server-side encryption algorithm: AES256 or aws:kms."
  type        = string
  default     = "AES256"
}

variable "kms_key_id" {
  description = "KMS key ARN. Required when sse_algorithm = aws:kms."
  type        = string
  default     = null
}

variable "block_public_acls" {
  type    = bool
  default = true
}

variable "block_public_policy" {
  type    = bool
  default = true
}

variable "ignore_public_acls" {
  type    = bool
  default = true
}

variable "restrict_public_buckets" {
  type    = bool
  default = true
}

variable "lifecycle_rules" {
  description = "Lifecycle rules: [{ id, enabled, expiration_days, noncurrent_expiration_days }]."
  type = list(object({
    id                         = string
    enabled                    = bool
    expiration_days            = optional(number)
    noncurrent_expiration_days = optional(number)
  }))
  default = []
}

variable "force_destroy" {
  description = "Allow destroy even when bucket is non-empty."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to the bucket."
  type        = map(string)
  default     = {}
}
