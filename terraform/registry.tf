data "azurerm_container_registry" "acr" {
  name                = "acrkuttjasin"
  resource_group_name = "rg-bootstrap"
}

