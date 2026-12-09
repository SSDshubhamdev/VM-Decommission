output "rsv_ids" {
  description = "Map of Recovery Services Vault IDs (covers both newly created and existing vaults)"
  value = merge(
    { for k, v in azurerm_recovery_services_vault.rsv : k => v.id },
    { for k, v in data.azurerm_recovery_services_vault.existing_rsv : k => v.id }
  )
}
 
output "backup_protected_vm_ids" {
  description = "Map of backup protected VM IDs"
  value       = { for k, v in azurerm_backup_protected_vm.backup : k => v.id }
}