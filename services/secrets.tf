resource "github_actions_secret" "azure_client_id" {
  for_each        = toset(data.github_repositories.azure_container_apps.names)
  repository      = each.value
  secret_name     = "AZURE_CLIENT_ID"
  plaintext_value = azurerm_user_assigned_identity.github.client_id
}

resource "github_actions_secret" "azure_subscription_id" {
  for_each        = toset(data.github_repositories.azure_container_apps.names)
  repository      = each.value
  secret_name     = "AZURE_SUBSCRIPTION_ID"
  plaintext_value = data.azurerm_subscription.current.id
}

resource "github_actions_secret" "azure_tenant_id" {
  for_each        = toset(data.github_repositories.azure_container_apps.names)
  repository      = each.value
  secret_name     = "AZURE_TENANT_ID"
  plaintext_value = data.azurerm_subscription.current.tenant_id
}
