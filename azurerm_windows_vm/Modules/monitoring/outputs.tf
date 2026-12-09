output "ama_extension_ids" {
  description = "Map of Azure Monitor Agent extension IDs"
  value       = { for k, v in azurerm_virtual_machine_extension.ama_windows : k => v.id }
}
 
output "dcra_ids" {
  description = "Map of Data Collection Rule Association IDs"
  value       = { for k, v in azurerm_monitor_data_collection_rule_association.dcra : k => v.id }
}
 
output "dcea_ids" {
  description = "Map of Data Collection Endpoint Association IDs"
  value       = { for k, v in azurerm_monitor_data_collection_rule_association.dcea : k => v.id }
}