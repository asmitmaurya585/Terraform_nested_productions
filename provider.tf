
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
  backend "azurerm" {
  resource_group_name   = "asmit1"
    storage_account_name  = "asmit2"
    container_name        = "asmitcont"
    key                   = "terraform.tfstate"
    }
}

provider "azurerm" {
  features {}
}
    