# Data sources for existing resources
data "azurerm_resource_group" "rg" {
   for_each = var.windows_vms
   name     = each.value.rg_name
}
 
data "azurerm_virtual_network" "vnet" {
  for_each            = var.windows_vms
  name                = each.value.vnet_name
  resource_group_name = coalesce(try(each.value.network_rg_name, null), each.value.rg_name)
}
 
data "azurerm_subnet" "subnet" {
  for_each             = var.windows_vms
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = coalesce(try(each.value.network_rg_name, null), each.value.rg_name)
}
 
data "azurerm_shared_image_version" "sig" {
  for_each            = var.windows_vms
  provider            = azurerm.image
  name                = "0.0.1"
  image_name          = "ShubhamVmimage"
  gallery_name        = var.shared_image_gallery_name
  resource_group_name = var.shared_image_rg_name
}
 
 
data "azurerm_monitor_data_collection_rule" "dcr" {
  provider            = azurerm.law
  for_each            = var.windows_vms
  name                = each.value.dcr_name
  resource_group_name = var.dcr_rgname
}
 
data "azurerm_monitor_data_collection_endpoint" "dce" {
  provider            = azurerm.law
  for_each            = var.windows_vms
  name                = each.value.dce_name
  resource_group_name = var.dce_rgname
}
 
data "azurerm_key_vault" "kv" {
   for_each            = var.windows_vms
   name                = var.kv_name
   resource_group_name = each.value.rg_name
}
 
resource "random_password" "vm_password" {
  for_each         = var.windows_vms
  length           = 15
  min_lower        = 2
  min_numeric      = 2
  min_special      = 2
  min_upper        = 2
  override_special = "!#$%&()*+,-./:;<=>?@[]^_{|}~"
  special          = true
}
 
#Generate a random integer between 1000 and 9999
resource "random_integer" "secret_suffix" {
  min = 1000
  max = 9999
}