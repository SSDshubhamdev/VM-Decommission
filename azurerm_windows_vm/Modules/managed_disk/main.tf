resource "azurerm_managed_disk" "disk" {
  for_each             = var.vm_configs
  name                 = "${each.key}-${each.value.data_disk01.disk_name}"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = each.value.data_disk01.storage_account_type
  create_option        = "Empty"
  disk_size_gb         = each.value.data_disk01.disk_size_gb
 
  tags = var.tags
}
 
resource "azurerm_virtual_machine_data_disk_attachment" "attachment" {
  for_each           = var.vm_configs
  managed_disk_id    = azurerm_managed_disk.disk[each.key].id
  virtual_machine_id = var.vm_ids[each.key]
  lun                = each.value.disk_attachment.lun
  caching            = "ReadWrite"
}