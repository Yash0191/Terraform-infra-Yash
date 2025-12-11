terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.49.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "rg-backend11"
    storage_account_name = "stgbackend11"
    container_name = "bucket"
    key = "dev.tfstate"
    
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}