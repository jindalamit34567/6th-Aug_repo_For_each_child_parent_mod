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
  subscription_id = "491cb43e-b016-488a-abf7-ab499d51bfee"

}