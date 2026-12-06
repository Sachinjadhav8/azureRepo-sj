resource_group_name = "rg-dev-app01azzza2345699"

location = "East US"

subscription_id = "28308a8a-3b24-4f9f-bd89-63306c8aa5d4"

tags = {
  Environment = "Dev"
  Owner       = "DevOps"
  Project     = "Terraform"
}

#################################################
# Variables for AKS cluster
#################################################

aks_resource_group_name      = "aks-cluster"
aks_vnet_name                = "aks-vnet"
aks_vnet_resource_group_name = "aks-cluster"
aks_subnet_name              = "aks-vnet-subnet"
aks_cluster_name             = "aks-nonprod-cmn-01"
aks_dns_prefix               = "aksnonprod"

syspool_node_count = 2
syspool_vm_size    = "Standard_D2s_v4"

aks_oidc_issuer_enabled = true

aks_namespaces_nonprod = [
  "ns-latam-dev",
  "ns-latam-tst",
]

environment = "nonprod"


#################################################
# Azure Container Registry (ACR)
#################################################

acr_name               = "acrnnonprodc"
acr_resource_group_name = "aks-cluster"
acr_sku                = "Basic"
acr_admin_enabled      = false

#################################################
# User node pools
#################################################

# User node pools (list of names)
user_nodepool_names = ["afwpoolt01"]

# Shared settings for all user pools
user_nodepool_vm_size    = "Standard_D2s_v4" # "Standard_DS2_v2"
user_nodepool_min_count  = 1
user_nodepool_max_count  = 2

# prevent_destroy = false # allows intentional destroy/recreate