terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.90"
    }
  }
}

provider "azurerm" {
  features {}
}

variable "primary_region" {
  type    = string
  default = "centralindia"
}

variable "dr_region" {
  type    = string
  default = "southindia"
}

resource "azurerm_resource_group" "primary" {
  name     = "rg-bcdr-primary-prod"
  location = var.primary_region
}

resource "azurerm_resource_group" "dr" {
  name     = "rg-bcdr-secondary-dr"
  location = var.dr_region
}

resource "azurerm_recovery_services_vault" "dr_vault" {
  name                = "rsv-enterprise-bcdr-dr"
  location            = azurerm_resource_group.dr.location
  resource_group_name = azurerm_resource_group.dr.name
  sku                 = "Standard"
  storage_mode_type   = "GeoRedundant"
  soft_delete_enabled = true
}

resource "azurerm_backup_policy_vm" "tier1_daily" {
  name                = "policy-tier1-daily-crossregion"
  resource_group_name = azurerm_resource_group.dr.name
  recovery_vault_name = azurerm_recovery_services_vault.dr_vault.name

  backup {
    frequency = "Daily"
    time      = "02:00"
  }

  retention_daily {
    count = 30
  }
}
