locals {
  # VMs that require a new Recovery Services Vault to be created
  new_rsv_configs = { for k, v in var.vm_configs : k => v if lookup(v, "create_new_rsv", true) == true }
 
  # VMs that will use an existing Recovery Services Vault in the same resource group
  existing_rsv_configs = { for k, v in var.vm_configs : k => v if lookup(v, "create_new_rsv", true) == false }
 
  # Merged vault names from both newly created and existing RSVs
  rsv_names = merge(
    { for k, v in azurerm_recovery_services_vault.rsv : k => v.name },
    { for k, v in data.azurerm_recovery_services_vault.existing_rsv : k => v.name }
  )
}
 
# Create a new Recovery Services Vault
resource "azurerm_recovery_services_vault" "rsv" {
  for_each            = local.new_rsv_configs
  name                = each.value.rsv_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
 
  tags = var.tags
}
 
# Reference an existing Recovery Services Vault in the same resource group as the VM
data "azurerm_recovery_services_vault" "existing_rsv" {
  for_each            = local.existing_rsv_configs
  name                = each.value.rsv_name
  resource_group_name = var.resource_group_name
}
 
data "azurerm_backup_policy_vm" "policy" {
  for_each            = var.vm_configs
  name                = each.value.policy_name
  recovery_vault_name = each.value.rsv_name
  resource_group_name = var.resource_group_name
 
  depends_on = [azurerm_recovery_services_vault.rsv]
}
 
resource "azurerm_backup_protected_vm" "backup" {
  for_each            = var.vm_configs
  resource_group_name = var.resource_group_name
  recovery_vault_name = each.value.rsv_name
  source_vm_id        = var.vm_ids[each.key]
  backup_policy_id    = data.azurerm_backup_policy_vm.policy[each.key].id
 
  depends_on = [azurerm_recovery_services_vault.rsv]
}