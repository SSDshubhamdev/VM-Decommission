output "nic_ids" {
  description = "Map of NIC IDs"
  value       = { for k, v in azurerm_network_interface.nic : k => v.id }
}
 
output "nic_private_ips" {
  description = "Map of private IP addresses"
  value       = { for k, v in azurerm_network_interface.nic : k => v.private_ip_address }
}