variable "name" {
  description = "Server name. Must be globally unique, 3-63 chars, lowercase alphanumeric and hyphens only."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy into."
  type        = string
}

variable "location" {
  description = "Azure region. Must match the resource group location."
  type        = string
}

variable "administrator_login" {
  description = "Admin username. Cannot be azure_superuser, admin, root, guest, or public."
  type        = string
}

variable "administrator_password" {
  description = "Admin password. Treat as sensitive."
  type        = string
  sensitive   = true
}

variable "sku_name" {
  description = "SKU name. Format: {tier}_{compute}. E.g. GP_Standard_D4s_v3."
  type        = string
  default     = "GP_Standard_D4s_v3"
}

variable "postgres_version" {
  description = "PostgreSQL major version."
  type        = string
  default     = "15"
}

variable "storage_mb" {
  description = "Storage size in MB. Min 32768."
  type        = number
  default     = 32768
}

variable "storage_auto_grow_enabled" {
  description = "Enable automatic storage growth."
  type        = bool
  default     = true
}

variable "backup_retention_days" {
  description = "Automated backup retention in days. Range: 7-35."
  type        = number
  default     = 7
}

variable "geo_redundant_backup_enabled" {
  description = "Enable geo-redundant backups."
  type        = bool
  default     = false
}

variable "high_availability_mode" {
  description = "HA mode. Valid: Disabled, ZoneRedundant, SameZone."
  type        = string
  default     = "Disabled"
}

variable "delegated_subnet_id" {
  description = "Subnet ID for VNet injection. Omit for public access."
  type        = string
  default     = null
}

variable "private_dns_zone_id" {
  description = "Private DNS zone ID. Required when delegated_subnet_id is set."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the server."
  type        = map(string)
  default     = {}
}
