data "azurerm_key_vault" "domain_join" {
  count = length(local.domain_join_configs) > 0 ? 1 : 0

  name                = var.kv_name
  resource_group_name = var.resource_group_name
}

data "azurerm_key_vault_secret" "domain_join" {
  count = length(local.domain_join_configs) > 0 ? 1 : 0

  name         = var.domain_join_secret_name
  key_vault_id = data.azurerm_key_vault.domain_join[0].id
}