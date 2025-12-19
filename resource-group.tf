resource "azurerm_resource_group" "capps" {
  name     = var.project_name
  location = var.location
}
