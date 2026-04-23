variable "name" {
  description = "Name of the resource group. Must be unique within the subscription."
  type        = string

  validation {
    condition     = length(var.name) <= 90 && can(regex("^[a-zA-Z0-9._-]+$", var.name))
    error_message = "Resource group name must be ≤90 chars and contain only alphanumerics, hyphens, underscores, or periods."
  }
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
  default     = "eastus2"
}

variable "tags" {
  description = "Tags to apply to the resource group."
  type        = map(string)
  default     = {}
}
