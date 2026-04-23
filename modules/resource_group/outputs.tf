output "name" {
  description = "The resource group name."
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "The resource group location."
  value       = azurerm_resource_group.this.location
}

output "id" {
  description = "The full Azure resource ID of the resource group."
  value       = azurerm_resource_group.this.id
}
