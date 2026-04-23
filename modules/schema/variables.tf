variable "database" {
  description = "Name of the parent database."
  type        = string
}

variable "name" {
  description = "Schema name. Uppercase convention."
  type        = string
}

variable "data_retention_time_in_days" {
  description = "Time Travel retention in days."
  type        = number
  default     = 1
}

variable "is_transient" {
  description = "Create as transient schema."
  type        = bool
  default     = false
}

variable "is_managed" {
  description = "Enable managed access."
  type        = bool
  default     = false
}

variable "comment" {
  description = "Human-readable description."
  type        = string
  default     = ""
}
