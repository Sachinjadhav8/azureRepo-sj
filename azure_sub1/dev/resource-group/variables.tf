variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

# ---------------------------------------------------------
# AKS VARIABLES
# ---------------------------------------------------------

variable "aks_resource_group_name" {
  type = string
}

variable "aks_vnet_name" {
  type = string
}

variable "aks_vnet_resource_group_name" {
  type = string
}

variable "aks_subnet_name" {
  type = string
}

variable "aks_cluster_name" {
  type = string
}

variable "aks_dns_prefix" {
  type = string
}

variable "enable_private_endpoint" {
  type    = bool
  default = false
}

variable "aks_namespaces_nonprod" {
  type    = list(string)
  default = []
}

variable "aks_namespaces_prod" {
  type    = list(string)
  default = []
}

# ---------------------------------------------------------
# VARIABLES TO ENABLE OIDC AND WIF
# ---------------------------------------------------------

variable "aks_oidc_issuer_enabled" {
  description = "Enable OIDC for AKS cluster"
  type        = bool
  default     = false
}

# ---------------------------------------------------------
# MULTIPLE AKS CLUSTERS
# ---------------------------------------------------------

variable "aks_list" {
  type = list(object({
    name           = string
    resource_group = string
  }))
  default = []
}

# ---------------------------------------------------------
# MULTIPLE LINUX VMs
# ---------------------------------------------------------

variable "vm_linux_list" {
  type = list(object({
    name           = string
    resource_group = string
  }))
  default = []
}

# ---------------------------------------------------------
# OPTIONAL: MULTIPLE WINDOWS VMs
# ---------------------------------------------------------

variable "vm_windows_list" {
  type = list(object({
    name           = string
    resource_group = string
  }))
  default = []
}

# ---------------------------------------------------------
# ACR VARIABLES
# ---------------------------------------------------------

variable "acr_name" {
  type        = string
  description = "Name of the Azure Container Registry."
}

variable "acr_resource_group_name" {
  type        = string
  description = "Resource group for ACR."
}

variable "acr_sku" {
  type        = string
  default     = "Basic"
  description = "SKU for ACR (Basic, Standard, Premium)."
}

variable "acr_admin_enabled" {
  type        = bool
  default     = false
  description = "Enable admin user for ACR."
}

# ---------------------------------------------------------
# USER NODE POOL VARIABLES
# ---------------------------------------------------------

variable "user_nodepool_names" {
  description = "List of user node pool names"
  type        = list(string)
  default     = []
}

variable "user_nodepool_vm_size" {
  description = "VM size for all user node pools"
  type        = string
  default     = "Standard_DS2_v2"
}

variable "user_nodepool_min_count" {
  description = "Minimum node count for user node pools"
  type        = number
  default     = 0
}

variable "user_nodepool_max_count" {
  description = "Maximum node count for user node pools"
  type        = number
  default     = 2
}

# ---------------------------------------------------------
# AKS KUBERNETES VERSION
# ---------------------------------------------------------

variable "kubernetes_version" {
  description = "AKS Kubernetes version for cluster and node pools"
  type        = string
  default     = null
}
variable "subscription_id" {
  type = string
}