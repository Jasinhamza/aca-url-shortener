output "fqdn" {
  description = "Address of the Postgres server"
  value       = azurerm_postgresql_flexible_server.main.fqdn
}

output "database_name" {
  description = "Name of database"
  value       = azurerm_postgresql_flexible_server_database.main.name
}

output "administrator_login" {
  description = "Name of admin login"
  value       = azurerm_postgresql_flexible_server.main.administrator_login
}