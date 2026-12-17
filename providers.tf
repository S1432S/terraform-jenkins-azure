terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}

  use_msi                         = true
  subscription_id                 = "ed66f6b2-d3d7-4618-b26a-516b0b384390"
  resource_provider_registrations = "none"
}
