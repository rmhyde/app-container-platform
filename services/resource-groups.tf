resource "azurerm_resource_group" "service" {
  for_each = toset(data.github_repositories.azure_container_apps.names)
  name     = "service-${each.value}-rg"
  location = var.location
}

resource "azurerm_role_assignment" "github_to_service" {
  for_each             = azurerm_resource_group.service
  scope                = "${data.azurerm_subscription.current.id}/resourceGroups/${each.value.name}"
  role_definition_name = "Contributor"
  principal_id         = azurerm_user_assigned_identity.github.principal_id
  depends_on           = [azurerm_user_assigned_identity.github, azurerm_resource_group.service]
}
