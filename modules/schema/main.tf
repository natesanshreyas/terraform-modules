resource "snowflake_schema" "this" {
  database                    = var.database
  name                        = var.name
  data_retention_time_in_days = var.is_transient ? 0 : var.data_retention_time_in_days
  is_transient                = var.is_transient
  is_managed                  = var.is_managed
  comment                     = var.comment
}
