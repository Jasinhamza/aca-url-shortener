data "azurerm_container_registry" "acr" {
  name                = "acrkuttjasin"
  resource_group_name = "rg-bootstrap"
}

resource "azurerm_role_assignment" "acr_pull" {
  scope                = data.azurerm_container_registry.acr.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_user_assigned_identity.main.principal_id
}