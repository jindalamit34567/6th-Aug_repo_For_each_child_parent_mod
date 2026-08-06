terraform {
    required_providers {
        azurerm = {
        source  = "hashicorp/azurerm"
        version = "4.0"
        }
    }
}

provider "azurerm" {
    features {}
    subscription_id = "45f21152-fc18-4526-8284-1b1d0ffb7d59"
}