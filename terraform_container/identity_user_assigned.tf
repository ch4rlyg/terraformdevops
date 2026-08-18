
#IDENTITY USER - ASIGNED : PERMISOS KEYVAULT Y CONTAINER REGISTRY
resource "azurerm_user_assigned_identity" "identity_01" {
  resource_group_name = azurerm_resource_group.rg_01.name
  location            = azurerm_resource_group.rg_01.location
  name                = "id-ca-dev-westus2-001"
  tags                = var.tags
}

resource "azurerm_role_assignment" "identity_kv_secrets" {
  scope                = azurerm_key_vault.kv_01.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.identity_01.principal_id
}

resource "azurerm_role_assignment" "identity_acr_pull" {
  scope                = data.azurerm_container_registry.acr-01.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_user_assigned_identity.identity_01.principal_id
}