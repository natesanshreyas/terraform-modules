variable "name" {
  description = "Warehouse name. Uppercase convention."
  type        = string
}

variable "warehouse_size" {
  description = "Compute size: X-Small, Small, Medium, Large, X-Large, 2X-Large, 3X-Large, 4X-Large."
  type        = string
  default     = "X-Small"
}

variable "auto_suspend" {
  description = "Seconds of inactivity before auto-suspend. Min 60."
  type        = number
  default     = 300
}

variable "auto_resume" {
  description = "Automatically resume on query submission."
  type        = bool
  default     = true
}

variable "initially_suspended" {
  description = "Start warehouse in suspended state."
  type        = bool
  default     = true
}

variable "max_cluster_count" {
  description = "Maximum number of clusters."
  type        = number
  default     = 1
}

variable "min_cluster_count" {
  description = "Minimum number of clusters."
  type        = number
  default     = 1
}

variable "scaling_policy" {
  description = "Cluster scaling policy: STANDARD or ECONOMY."
  type        = string
  default     = "STANDARD"
}

variable "warehouse_type" {
  description = "Warehouse type: STANDARD or SNOWPARK-OPTIMIZED."
  type        = string
  default     = "STANDARD"
}

variable "statement_timeout_in_seconds" {
  description = "Cancel queries running longer than this. 0 = no timeout."
  type        = number
  default     = 3600
}

variable "comment" {
  description = "Human-readable description."
  type        = string
  default     = ""
}
