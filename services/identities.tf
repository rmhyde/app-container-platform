
resource "azurerm_user_assigned_identity" "github" {
  name                = "github-container-app-identity"
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_federated_identity_credential" "service" {
  for_each            = toset(data.github_repositories.azure_container_apps.names)
  name                = "repo-${each.value}"
  subject             = "repo:${var.github_org}/${each.value}:ref:refs/heads/main"
  parent_id           = azurerm_user_assigned_identity.github.id
  resource_group_name = var.resource_group_name
  audience            = ["api://AzureADTokenExchange"]
  issuer              = "https://token.actions.githubusercontent.com"
}

data "azurerm_subscription" "current" {
}

resource "azurerm_role_assignment" "github_capps_contributor" {
  scope                = "${data.azurerm_subscription.current.id}/resourceGroups/${var.resource_group_name}"
  role_definition_name = "Contributor"
  principal_id         = azurerm_user_assigned_identity.github.principal_id
  depends_on           = [azurerm_user_assigned_identity.github]
}
