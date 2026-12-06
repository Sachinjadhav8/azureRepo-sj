# Core AKS variables

variable "aks_resource_group_name" {
  description = "Resource group name for the AKS cluster"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "aks_vnet_name" {
  description = "Virtual network name for AKS"
  type        = string
}

variable "aks_vnet_resource_group_name" {
  description = "Resource group name of the AKS VNet"
  type        = string
}

variable "aks_subnet_name" {
  description = "Subnet name for AKS cluster"
  type        = string
}

variable "aks_cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
}

variable "aks_dns_prefix" {
  description = "DNS prefix for AKS cluster"
  type        = string
}

# Common variables

// variable "resource_group_name" {
//   description = "Resource group name for shared resources"
//   type        = string
// }

variable "tags" {
  description = "Map of tags to apply to resources"
  type        = map(string)
  default     = {}
}

# Network Security Group rules

variable "nsg_rules" {
  description = "List of NSG rules to apply"
  type = list(object({
    name                     = string
    priority                 = number
    direction                = string
    access                   = string
    protocol                 = string
    source_port_range        = string
    destination_port_range   = string
    source_address_prefix    = string
    destination_address_prefix = string
  }))
  default = []
}

// variable "attach_acr_name" {
//   type        = string
//   description = "Name of the ACR to attach to the AKS cluster."
// }

variable "syspool_node_count" {
  description = "Number of nodes in the system pool"
  type        = number
  default     = 2
}

variable "syspool_vm_size" {
  description = "VM size for the system pool nodes"
  type        = string
  default     = "Standard_D2s_v4"
}

# Worker Node Pool variables
# List of user node pool names

variable "user_nodepool_names" {
  description = "List of user node pool names"
  type        = list(string)
  default     = []
}

variable "user_nodepool_vm_size" {
  description = "VM size for all user node pools"
  type        = string
  default     = "Standard_D2s_v4"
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

// variable "prevent_destroy" {
//   description = "Enable lifecycle prevent_destroy safeguard for AKS cluster and node pools"
//   type        = bool
//   default     = true
// }

// variable "attach_acr_name" {
//   type        = string
//   description = "Name of the ACR to attach to the AKS cluster."
// }

// variable "acr_resource_group_name" {
//   type        = string
//   description = "Resource group name of the ACR."
// }

// variable "attach_acr" {
//   type        = bool
//   default     = true
//   description = "Whether to attach AKS cluster to ACR with AcrPull role."
// }

variable "kubernetes_version" {
  type        = string
  default     = null
  description = "Optional AKS Kubernetes version"
}

# Variables to enable OIDC and WIF

variable "oidc_issuer_enabled" {
  description = "Enable OIDC for AKS cluster"
  type        = bool
  default     = false
}

variable "workload_identity_enabled" {
  description = "Enable WIF AKS cluster"
  type        = bool
  default     = false
}