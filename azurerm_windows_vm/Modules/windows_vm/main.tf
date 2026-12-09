locals {
  # 1. Filters if this specific VM needs a brand NEW Availability Set
  new_as_configs = { 
    for k, v in var.vm_configs : 
    coalesce(v.availability_set_name, "${k}-as") => v 
    if lookup(v, "use_availability_set", false) == true && lookup(v, "create_new_as", true) == true 
  }
 
  # 2. Filters if this specific VM references an EXISTING Availability Set
  existing_as_configs = { 
    for k, v in var.vm_configs : 
    v.availability_set_name => v 
    if lookup(v, "use_availability_set", false) == true && lookup(v, "create_new_as", true) == false 
  }
 
  # 3. Merges the IDs using the Availability Set name as the lookup key
  as_ids = merge(
    { for k, v in azurerm_availability_set.as : k => v.id },
    { for k, v in data.azurerm_availability_set.existing_as : k => v.id }
  )
}
 
# Creates a new Availability Set only if the condition matches
resource "azurerm_availability_set" "as" {
  for_each            = local.new_as_configs
  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  managed                      = true
  platform_fault_domain_count  = lookup(each.value, "fault_domain_count", 2)
  platform_update_domain_count = lookup(each.value, "update_domain_count", 5)
}
 
# Reads an existing Availability Set from Azure only if the condition matches
data "azurerm_availability_set" "existing_as" {
  for_each            = local.existing_as_configs
  name                = each.key
  resource_group_name = each.value.resource_group_name
}
 
resource "azurerm_windows_virtual_machine" "vm" {
  for_each            = var.vm_configs
  name                = each.key
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = each.value.size
  admin_username      = "azureuser"
  admin_password      = var.admin_password
  availability_set_id = lookup(each.value, "use_availability_set", false) == true ? local.as_ids[coalesce(each.value.availability_set_name, "${each.key}-as")] : null
  network_interface_ids = [var.nic_ids[each.key]]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }
 
  source_image_id = var.source_image_ids[each.key]

 
  boot_diagnostics {
    storage_account_uri = null
  }
 
  # Patch Configuration
  patch_mode                                             = "AutomaticByPlatform"
  bypass_platform_safety_checks_on_user_schedule_enabled = true
  patch_assessment_mode                                  = "AutomaticByPlatform"
  provision_vm_agent                                     = true
  encryption_at_host_enabled                             = false
  security_type                                          = "TrustedLaunch"
  secure_boot_enabled                                    = true
  vtpm_enabled                                           = true
 
  tags = var.tags
}