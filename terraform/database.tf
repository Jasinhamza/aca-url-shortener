module "database" {
  source = "./modules/database"

  name                   = "psql-urlshortener-jasin"
  resource_group_name    = azurerm_resource_group.main.name
  location               = azurerm_resource_group.main.location
  administrator_login    = "jasinhamz"
  administrator_password = var.db_password
  tags                   = local.tags
}

moved {
  from = azurerm_postgresql_flexible_server.main
  to   = module.database.azurerm_postgresql_flexible_server.main
}

moved {
  from = azurerm_postgresql_flexible_server_database.main
  to   = module.database.azurerm_postgresql_flexible_server_database.main
}

moved {
  from = azurerm_postgresql_flexible_server_firewall_rule.azure
  to   = module.database.azurerm_postgresql_flexible_server_firewall_rule.azure
}