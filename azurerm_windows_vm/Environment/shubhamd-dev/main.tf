# Network Interface Module
module "network_interface" {
  source = "../../Modules/network_interface"
 
  for_each            = var.windows_vms
  vm_configs          = { (each.key) = each.value }
  location            = each.value.location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  subnet_id           = data.azurerm_subnet.subnet[each.key].id
  tags                = var.tags
}
 
# Windows VM Module
locals {
  vm_size_overrides = {
    AZUSE-WINTST046 = "Standard_D2alds_v6"
  }
}

module "windows_vm" {
  source = "../../Modules/windows_vm"
 
  for_each            = var.windows_vms
  vm_configs = {
    (each.key) = merge(each.value, {
      size = lookup(local.vm_size_overrides, each.key, each.value.size)
    })
  }
  location            = each.value.location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  admin_password      = random_password.vm_password[each.key].result
  nic_ids             = module.network_interface[each.key].nic_ids
  source_image_ids    = { (each.key) = data.azurerm_shared_image_version.sig[each.key].id }
  tags                = var.tags
  depends_on = [module.network_interface, azurerm_key_vault_secret.vm_secret]
}
 
# Managed Disk Module
module "managed_disk" {
  source = "../../Modules/managed_disk"
 
  for_each            = var.windows_vms
  vm_configs          = { (each.key) = each.value }
  location            = each.value.location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  vm_ids              = module.windows_vm[each.key].vm_ids
  tags                = var.tags
 
  depends_on = [module.windows_vm]
}
 
# Store each Generated Password securely in Existing azure key vault
resource "azurerm_key_vault_secret" "vm_secret" { 
  for_each = var.windows_vms
	name                = "${each.key}-winpassword"
	value               = random_password.vm_password[each.key].result
	key_vault_id        = data.azurerm_key_vault.kv[each.key].id
  expiration_date     = timeadd(timestamp(), "1440h")
}
 
# Backup Module
module "backup" {
  source = "../../Modules/backup"
 
  for_each            = var.windows_vms
  vm_configs          = { (each.key) = each.value }
  location            = each.value.location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  vm_ids              = module.windows_vm[each.key].vm_ids
  tags                = var.tags
 
  depends_on = [module.windows_vm]
}
 
 
# Monitoring Module
module "monitoring" {
  source = "../../Modules/monitoring"
 
  for_each   = var.windows_vms
  vm_configs = { (each.key) = each.value }
  vm_ids     = module.windows_vm[each.key].vm_ids
  dcr_ids    = { (each.key) = data.azurerm_monitor_data_collection_rule.dcr[each.key].id }
  dce_ids    = { (each.key) = data.azurerm_monitor_data_collection_endpoint.dce[each.key].id }
  tags       = var.tags
 
  depends_on = [module.windows_vm]
}
 
# Domain Join
module "domain_join" {
  source = "../../Modules/domain_join"

  for_each = var.windows_vms

  vm_configs = {
    (each.key) = each.value
  }
  vm_ids                   = module.windows_vm[each.key].vm_ids
  resource_group_name      = data.azurerm_resource_group.rg[each.key].name
  kv_name                  = var.kv_name
  domain_name              = var.domain_name
  domain_join_user         = var.domain_join_user
  domain_join_secret_name = var.domain_join_secret_name
  tags                     = var.tags

  depends_on = [module.windows_vm, module.monitoring]
}