module "resource_group" {
  source = "../../../_modules/resourceGroup"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}


# ---------------------------------------------------------
# AKS MODULE
# ---------------------------------------------------------
module "aks_cluster" {
  source = "../../../_modules/aks_cluster"

  aks_resource_group_name     = var.aks_resource_group_name
  location                    = var.location
  aks_vnet_name               = var.aks_vnet_name
  aks_vnet_resource_group_name = var.aks_vnet_resource_group_name
  aks_subnet_name             = var.aks_subnet_name
  aks_cluster_name            = var.aks_cluster_name
  aks_dns_prefix              = var.aks_dns_prefix
  kubernetes_version          = var.kubernetes_version
  oidc_issuer_enabled         = var.aks_oidc_issuer_enabled
  // # Attach ACR
  // attach_acr_name          = module.acr.name
  // acr_resource_group_name  = var.acr_resource_group_name
  // attach_acr               = true
    # System node pool
  // syspool_node_count = var.syspool_node_count
  // syspool_vm_size    = var.syspool_vm_size

  # 👇 Pass user node pool variables down to the module
  user_nodepool_names     = var.user_nodepool_names
  user_nodepool_vm_size   = var.user_nodepool_vm_size
  user_nodepool_min_count = var.user_nodepool_min_count
  user_nodepool_max_count = var.user_nodepool_max_count
  #prevent_destroy         = var.prevent_destroy
}

// # ---------------------------------------------------------
// # GET AKS CLUSTER DETAILS
// # ---------------------------------------------------------
// data "azurerm_kubernetes_cluster" "aks" {
//   name                = var.aks_cluster_name
//   resource_group_name = var.aks_resource_group_name
// }

// # ---------------------------------------------------------
// # KUBERNETES PROVIDER
// # ---------------------------------------------------------
// provider "kubernetes" {
//   host                   = data.azurerm_kubernetes_cluster.aks.kube_config[0].host
//   client_certificate     = base64decode(data.azurerm_kubernetes_cluster.aks.kube_config[0].client_certificate)
//   client_key             = base64decode(data.azurerm_kubernetes_cluster.aks.kube_config[0].client_key)
//   cluster_ca_certificate = base64decode(data.azurerm_kubernetes_cluster.aks.kube_config[0].cluster_ca_certificate)
// }

// # ---------------------------------------------------------
// # NAMESPACES
// # ---------------------------------------------------------
// # Nonprod namespaces
// resource "kubernetes_namespace_v1" "nonprod" {
//   for_each = toset(var.aks_namespaces_nonprod)

//   metadata {
//     name = each.key
//   }

//   depends_on = [module.aks_cluster]
// }


############################################################

# ---------------------------------------------------------
# ACR MODULE
# ---------------------------------------------------------
module "acr" {
  source              = "../../../_modules/container_registry"
  name                = var.acr_name
  resource_group_name = var.acr_resource_group_name
  location            = var.location
  sku                 = var.acr_sku        # Basic, Standard, Premium
  admin_enabled       = var.acr_admin_enabled
  tags                = var.tags
}

# Output ACR login server
output "acr_login_server" {
  value       = module.acr.login_server
  description = "ACR login server endpoint."
}