variable "identifier" {
  description = "Unique identifier for the RDS instance."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC to deploy into."
  type        = string
}

variable "subnet_ids" {
  description = "List of private subnet IDs for the DB subnet group (min 2, different AZs)."
  type        = list(string)
}

variable "db_password" {
  description = "Master password. Inject from Secrets Manager — never hardcode."
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Name of the default database."
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username."
  type        = string
  default     = "dbadmin"
}

variable "engine_version" {
  description = "PostgreSQL engine version."
  type        = string
  default     = "15.4"
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.medium"
}

variable "allocated_storage" {
  description = "Initial storage in GB."
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Maximum storage for autoscaling. 0 disables autoscaling."
  type        = number
  default     = 100
}

variable "storage_type" {
  description = "Storage type: gp2, gp3, io1."
  type        = string
  default     = "gp3"
}

variable "multi_az" {
  description = "Enable Multi-AZ for high availability."
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Backup retention in days."
  type        = number
  default     = 7
}

variable "deletion_protection" {
  description = "Prevent accidental deletion."
  type        = bool
  default     = true
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on deletion."
  type        = bool
  default     = false
}

variable "ingress_cidr_blocks" {
  description = "CIDR blocks allowed to reach port 5432."
  type        = list(string)
  default     = []
}

variable "ingress_security_group_ids" {
  description = "Security group IDs allowed to reach port 5432."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
