/*data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  name                        = "${local.tags.environment}-vault-kv-01"
  location                    = local.location
  resource_group_name         = local.rg-name
  rbac_authorization_enabled  = false
  enabled_for_disk_encryption = false
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  tags                        = local.tags
  sku_name                    = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get", "List"
    ]

    secret_permissions = [
      "Get", "Set", "List", "Delete", "Purge", "Recover"
    ]
  }
}*/