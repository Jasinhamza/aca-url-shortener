module "container_app" {
  source = "./modules/container-app"

  resource_group_name     = azurerm_resource_group.main.name
  resource_group_location = azurerm_resource_group.main.location
  registry_id             = data.azurerm_container_registry.acr.id
  registry_login_server   = data.azurerm_container_registry.acr.login_server
  image_tag               = var.image_tag
  db_host                 = module.database.fqdn
  db_name                 = module.database.database_name
  db_user                 = module.database.administrator_login
  db_password             = var.db_password
  jwt_secret              = var.jwt_secret
  tags                    = local.tags
}

moved {
  from = azurerm_log_analytics_workspace.main
  to   = module.container_app.azurerm_log_analytics_workspace.main
}

moved {
  from = azurerm_container_app_environment.main
  to   = module.container_app.azurerm_container_app_environment.main
}

moved {
  from = azurerm_user_assigned_identity.main
  to   = module.container_app.azurerm_user_assigned_identity.main
}

moved {
  from = azurerm_container_app.kutt
  to   = module.container_app.azurerm_container_app.kutt
}

moved {
  from = azurerm_role_assignment.acr_pull
  to   = module.container_app.azurerm_role_assignment.acr_pull
}
