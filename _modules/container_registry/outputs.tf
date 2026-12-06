output "name" {
  value       = azurerm_container_registry.acr.name
  description = "The name of the Azure Container Registry."
}

output "login_server" {
  value       = azurerm_container_registry.acr.login_server
  description = "The login server URL of the ACR (e.g., acrname.azurecr.io)."
}

output "id" {
  value       = azurerm_container_registry.acr.id
  description = "The resource ID of the ACR."
}

output "admin_username" {
  value       = azurerm_container_registry.acr.admin_username
  description = "The admin username for the ACR (if admin_enabled = true)."
  sensitive   = true
}

output "admin_password" {
  value       = azurerm_container_registry.acr.admin_password
  description = "The admin password for the ACR (if admin_enabled = true)."
  sensitive   = true
}