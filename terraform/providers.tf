terraform {
  required_version = "~> 1.17"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-bootstrap"
    storage_account_name = "sttfstatejasin"
    container_name       = "tfstate"
    key                  = "aca-urlshortener.tfstate"
    use_azuread_auth     = true
  }
}


provider "azurerm" {
  features {}
}