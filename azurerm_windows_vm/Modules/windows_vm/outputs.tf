output "vm_ids" {
  description = "Map of VM IDs"
  value       = { for k, v in azurerm_windows_virtual_machine.vm : k => v.id }
}
 
output "vm_names" {
  description = "Map of VM names"
  value       = { for k, v in azurerm_windows_virtual_machine.vm : k => v.name }
}
 
output "vm_private_ips" {
  description = "Map of VM private IP addresses"
  value       = { for k, v in azurerm_windows_virtual_machine.vm : k => v.private_ip_address }
}
 
output "availability_set_ids" {
  description = "Map of Availability Set IDs referenced or created within this module instance."
  value       = local.as_ids
}