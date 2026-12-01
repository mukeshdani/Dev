terraform {
  cloud {
    organization = "Digital-Org-09"
    workspaces {
      name = "dev"
    }
  }
}


provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "mkd-rg" {
  name     = "mkd-rg-${terraform.workspace}"
  location = "East US"
  tags = {
    environment = terraform.workspace
  }
}