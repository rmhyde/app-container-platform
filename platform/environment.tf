terraform {
    required_providers {
        azurerm = {
            source  = "hashicorp/azurerm"
            version = "~> 3.0"
        }
    }
}

provider "azurerm" {
    features {}
}

resource "azurerm_resource_group" "main" {
    name     = var.resource_group_name
    location = var.location
}

resource "azurerm_log_analytics_workspace" "main" {
    name                = "${var.environment_name}-law"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name
    sku                 = "PerGB2018"
    retention_in_days   = 30
}

resource "azurerm_container_app_environment" "main" {
    name                           = var.environment_name
    location                       = azurerm_resource_group.main.location
    resource_group_name            = azurerm_resource_group.main.name
    log_analytics_workspace_id     = azurerm_log_analytics_workspace.main.id
}

output "container_app_environment_id" {
    value = azurerm_container_app_environment.main.id
}