output "id" {
  description = "Full resource ID of the PostgreSQL Flexible Server."
  value       = azurerm_postgresql_flexible_server.this.id
}

output "fqdn" {
  description = "Fully qualified domain name to connect to the server."
  value       = azurerm_postgresql_flexible_server.this.fqdn
}

output "name" {
  description = "Server name."
  value       = azurerm_postgresql_flexible_server.this.name
}
