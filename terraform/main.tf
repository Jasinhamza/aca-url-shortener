locals {
  tags = {
    project     = "aca-url-shortener"
    environment = "dev"
  }
}

resource "azurerm_resource_group" "main" {
  name     = "rg-aca-url-shortener"
  location = "Sweden Central"
  tags     = local.tags
}

resource "azurerm_container_registry" "acr" {
  name                = "acakuttjasin"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = false
  tags                = local.tags
}

resource "azurerm_postgresql_flexible_server" "main" {
  name                          = "psql-urlshortener-jasin"
  resource_group_name           = azurerm_resource_group.main.name
  location                      = azurerm_resource_group.main.location
  version                       = "16"
  public_network_access_enabled = true
  administrator_login           = "jasinhamz"
  administrator_password        = var.db_password
  zone                          = "1"

  storage_mb   = 32768
  storage_tier = "P4"

  sku_name = "B_Standard_B1ms"
  tags     = local.tags

}

resource "azurerm_postgresql_flexible_server_database" "main" {
  name      = "acakuttdb"
  server_id = azurerm_postgresql_flexible_server.main.id
  collation = "en_US.utf8"
  charset   = "UTF8"

}

resource "azurerm_postgresql_flexible_server_firewall_rule" "azure" {
  name             = "allow-azure-services"
  server_id        = azurerm_postgresql_flexible_server.main.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"

}