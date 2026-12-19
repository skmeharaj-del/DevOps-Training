terraform {
  required_version = ">=1.1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "2213e8b1-dbc7-4d54-8aff-b5e315df5e5b"
}
