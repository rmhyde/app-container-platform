data "github_repositories" "azure_container_apps" {
    query = "owner:${var.github_owner} topic:azure-container-app"
}

output "repositories" {
    value       = data.github_repositories.azure_container_apps.names
    description = "List of repository names"
}