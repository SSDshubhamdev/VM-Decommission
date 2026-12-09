locals {
  domain_join_configs = {
    for vm_name, config in var.vm_configs :
    vm_name => config
    if try(tobool(lookup(config, "enable_domain", false)), false)
  }
}

resource "azurerm_virtual_machine_extension" "domain_join" {
  for_each             = local.domain_join_configs
  name                 = "DomainJoin"
  virtual_machine_id   = var.vm_ids[each.key]
  publisher            = "Microsoft.Compute"
  type                 = "JsonADDomainExtension"
  type_handler_version = "1.3"

  settings = jsonencode({
    Name    = var.domain_name
    User    = var.domain_join_user
    Restart = "true"
    Options = "3"
  })

  protected_settings = jsonencode({
    Password = data.azurerm_key_vault_secret.domain_join[0].value
  })

  tags = var.tags
}