terraform {


    backend "azurerm" {
        resource_group_name  = "mytest"
        storage_account_name = "stdevo12587"
        container_name       = "tfstate"
        key                  = "dev.terraform.tfstate"
    }

    required_providers {
        azurerm = {
            source  = "hashicorp/azurerm"
            version = "~> 5.0"
        }
    }

}

provider "azurerm" {
    features {}
}