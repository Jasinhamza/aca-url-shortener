locals {
  tags = {
    project     = "aca-url-shortener"
    environment = "dev"
  }
}


resource "azurerm_resource_group" "main" {
  name     = "rg-bootstrap"
  location = "Sweden Central"

  tags = local.tags

}

resource "azurerm_storage_account" "main" {
  name                     = "sttfstatejasin"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  blob_properties {
    versioning_enabled = true
  }
  allow_nested_items_to_be_public = false

  tags = local.tags


}


resource "azurerm_storage_container" "main" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.main.id
  container_access_type = "private"
}

resource "azurerm_container_registry" "acr" {
  name                = "acrkuttjasin"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = false
  tags                = local.tags
}