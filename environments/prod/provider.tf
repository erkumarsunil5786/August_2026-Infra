terraform {
  backend "azurerm" {
    resource_group_name  = "sunil-rg"
    storage_account_name = "sunilstag202690"
    container_name       = "mycon"
    key                  = "myprodinfra.terraform.tfstate"
  }
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.1.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "ec16d7d8-bc8f-4e56-9366-8ceb1c3eaaa3"
}
