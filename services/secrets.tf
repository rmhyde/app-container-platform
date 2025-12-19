resource "github_actions_secret" "azure_client_id" {
  for_each        = toset(data.github_repositories.azure_container_apps.names)
  repository      = each.value
  secret_name     = "AZURE_CLIENT_ID"
  plaintext_value = azurerm_user_assigned_identity.github.client_id
}
