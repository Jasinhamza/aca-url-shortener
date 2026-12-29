
resource "azurerm_resource_group" "main" {
  name     = "rg-aca-url-shortener"
  location = "Sweden Central"
  tags     = local.tags
}
