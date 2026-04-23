output "name" {
  description = "Database name."
  value       = snowflake_database.this.name
}

output "id" {
  description = "Database identifier."
  value       = snowflake_database.this.id
}
