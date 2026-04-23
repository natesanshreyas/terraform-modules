output "name" {
  description = "Warehouse name."
  value       = snowflake_warehouse.this.name
}

output "id" {
  description = "Warehouse identifier."
  value       = snowflake_warehouse.this.id
}
