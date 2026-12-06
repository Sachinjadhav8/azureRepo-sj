resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_cluster_name
  location            = var.location
  resource_group_name = var.aks_resource_group_name
  dns_prefix          = var.aks_dns_prefix
  kubernetes_version   = var.kubernetes_version
  oidc_issuer_enabled  = var.oidc_issuer_enabled # Default is false
  workload_identity_enabled = var.workload_identity_enabled # Default is false

  default_node_pool {
    name           = "systempool"
    node_count     = var.syspool_node_count
    vm_size        = var.syspool_vm_size
    vnet_subnet_id = data.azurerm_subnet.aks.id
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"        # Azure CNI
    load_balancer_sku = "standard"
    outbound_type     = "loadBalancer"
    service_cidr   = "10.100.0.0/16"
    dns_service_ip = "10.100.0.10"
  }

  sku_tier = "Standard"

  // # ✅ Prevent accidental deletion of the cluster
  // lifecycle {
  //   prevent_destroy = var.prevent_destroy
  // }
}

data "azurerm_subnet" "aks" {
  name                 = var.aks_subnet_name
  resource_group_name  = var.aks_vnet_resource_group_name
  virtual_network_name = var.aks_vnet_name
}

resource "azurerm_kubernetes_cluster_node_pool" "userpools" {
  for_each = toset(var.user_nodepool_names)

  name                  = each.value
  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id
  vm_size               = var.user_nodepool_vm_size
  vnet_subnet_id        = data.azurerm_subnet.aks.id
  mode                  = "User"

  // enable_auto_scaling = true
  auto_scaling_enabled = true
  min_count           = var.user_nodepool_min_count
  max_count           = var.user_nodepool_max_count

  orchestrator_version = var.kubernetes_version # ✅ keep node pools aligned

  upgrade_settings {
    max_surge = "33%" # ✅ smoother rolling upgrades
  }

  node_labels = {
    nodepool = each.value
  }

  tags = {
    Purpose = "application-workloads"
  }
}