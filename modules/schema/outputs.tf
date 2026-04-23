output "name" {
  description = "Schema name."
  value       = snowflake_schema.this.name
}

output "database" {
  description = "Parent database name."
  value       = snowflake_schema.this.database
}

output "qualified_name" {
  description = "Fully qualified name: {database}.{schema}."
  value       = "${snowflake_schema.this.database}.${snowflake_schema.this.name}"
}
