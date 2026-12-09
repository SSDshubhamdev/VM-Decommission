# Azure Monitor Windows Agent Extension
resource "azurerm_virtual_machine_extension" "ama_windows" {
  for_each                   = var.vm_configs
  name                       = "AzureMonitorWindowsAgent"
  virtual_machine_id         = var.vm_ids[each.key]
  publisher                  = "Microsoft.Azure.Monitor"
  type                       = "AzureMonitorWindowsAgent"
  type_handler_version       = "1.2"
  auto_upgrade_minor_version = true
 
  tags = var.tags
}
 
# Data Collection Rule Association
resource "azurerm_monitor_data_collection_rule_association" "dcra" {
  for_each                = var.vm_configs
  name                    = "${each.key}-dcra"
  target_resource_id      = var.vm_ids[each.key]
  data_collection_rule_id = var.dcr_ids[each.key]
 
  depends_on = [azurerm_virtual_machine_extension.ama_windows]
}
 
# Data Collection Endpoint Association
resource "azurerm_monitor_data_collection_rule_association" "dcea" {
  for_each                    = var.vm_configs
  target_resource_id          = var.vm_ids[each.key]
  data_collection_endpoint_id = var.dce_ids[each.key]
 
  depends_on = [azurerm_virtual_machine_extension.ama_windows]
}