variable "name" {
  type        = string
  description = "Name of the Azure Container Registry."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group in which to create the ACR."
}

# variable "subscription_id" {
#   type = string
# }

variable "location" {
  type        = string
  description = "Azure region for the ACR."
}

variable "sku" {
  type        = string
  description = "SKU for ACR (Basic, Standard, Premium)."
}

variable "admin_enabled" {
  type        = bool
  description = "Enable admin user access for ACR."
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to the ACR."
}