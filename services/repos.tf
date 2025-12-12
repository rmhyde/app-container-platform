data "github_repositories" "azure_container_apps" {
    query = "org:${var.github_org} topic:azure-container-app"
}

output "repositories" {
    value       = data.github_repositories.azure_container_apps
    description = "List of repository names"
}