resource "azurerm_container_registry" "acr-01" {
  name                = var.acr_01_name
  resource_group_name = azurerm_resource_group.rg_01.name
  location            = azurerm_resource_group.rg_01.location
  sku                 = "Basic"
}