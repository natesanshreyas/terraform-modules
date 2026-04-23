resource "snowflake_database" "this" {
  name                            = var.name
  data_retention_time_in_days     = var.is_transient ? 0 : var.data_retention_time_in_days
  max_data_extension_time_in_days = var.max_data_extension_time_in_days
  is_transient                    = var.is_transient
  comment                         = var.comment
}
