output "app_fqdn" {
  description = "Public address of the container app"
  value       = azurerm_container_app.kutt.ingress[0].fqdn
}