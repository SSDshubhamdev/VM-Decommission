output "disk_ids" {
  description = "Map of managed disk IDs"
  value       = { for k, v in azurerm_managed_disk.disk : k => v.id }
}
 
output "disk_attachment_ids" {
  description = "Map of disk attachment IDs"
  value       = { for k, v in azurerm_virtual_machine_data_disk_attachment.attachment : k => v.id }
}