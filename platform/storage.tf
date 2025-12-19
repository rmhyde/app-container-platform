locals {
  storage_account_name = replace(var.project_name, "-", "")
}

resource "azurerm_storage_account" "capps" {
  name                     = local.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
