output "vm_ids" {
  description = "Map of all VM IDs"
  value       = { for k, v in module.windows_vm : k => v.vm_ids }
}
 
output "vm_private_ips" {
  description = "Map of all VM private IPs"
  value       = { for k, v in module.windows_vm : k => v.vm_private_ips }
}
 
output "nic_ids" {
  description = "Map of all NIC IDs"
  value       = { for k, v in module.network_interface : k => v.nic_ids }
}
 
output "disk_ids" {
  description = "Map of all managed disk IDs"
  value       = { for k, v in module.managed_disk : k => v.disk_ids }
}
 
output "availability_set_ids" {
  description = "A unified map of all Availability Set IDs used or created across all module instances."
  value       = merge([for k, mod in module.windows_vm : mod.availability_set_ids]...)
}