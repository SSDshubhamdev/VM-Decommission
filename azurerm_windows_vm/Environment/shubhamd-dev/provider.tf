terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.68.0"
    }
    random = {
       source  = "hashicorp/random"
      version = "~> 3.6"
     }
    }
  }
  
provider "azurerm" {
  features {}
  #skip_provider_registration = true
  subscription_id = var.subscription_id
}
 
provider "azurerm" {
  alias = "image"
  features {}
  subscription_id = var.image_subscription_id
}
 
provider "azurerm" {
  alias = "law"
  features {}
  subscription_id = var.law_subscription_id
}