terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "saldivar"

    workspaces {
      name = "manage_state"
    }
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {}
  subscription_id = "83f6614d-e618-4d1e-958f-2732e1e72ea5"
}