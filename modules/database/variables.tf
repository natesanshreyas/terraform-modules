variable "name" {
  description = "Database name. Uppercase convention. Alphanumeric and underscores only."
  type        = string
}

variable "data_retention_time_in_days" {
  description = "Time Travel retention window in days (0-90)."
  type        = number
  default     = 1
}

variable "max_data_extension_time_in_days" {
  description = "Maximum extension beyond data retention period."
  type        = number
  default     = 14
}

variable "is_transient" {
  description = "Create as transient database (no Time Travel)."
  type        = bool
  default     = false
}

variable "comment" {
  description = "Human-readable comment for the database."
  type        = string
  default     = ""
}
