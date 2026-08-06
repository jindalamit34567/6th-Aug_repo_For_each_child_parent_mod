terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.0.0"
    }
    
  }
}

provider "azurerm" {
  features {}
  subscription_id = "cb0866a1-933a-4b88-88fd-2e3b21d46ca7"

}