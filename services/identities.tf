
resource "azurerm_user_assigned_identity" "github_app_identity" {
    name = "github-container-app-identity"
    location = var.region
    resource_group_name = var.resource_group_name
}

resource "azurerm_federated_identity_credential" "github_app_credentials" {
    for_each = toset(data.github_repositories.azure_container_apps.names)
    name = "repo-${each.value}"
    subject = "repo:${var.github_org}/${each.value}:ref:refs/heads/main"
    parent_id = azurerm_user_assigned_identity.github_app_identity.id
    resource_group_name = var.resource_group_name
    audience = ["api://AzureADTokenExchange"]
    issuer = "https://token.actions.githubusercontent.com"
}
