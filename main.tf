module "services" {
  source = "./services"

  github_org          = var.github_org
  resource_group_name = azurerm_resource_group.capps.name
  location            = azurerm_resource_group.capps.location
}

module "platform" {
  source              = "./platform"
  environment_name    = var.project_name
  resource_group_name = azurerm_resource_group.capps.name
  location            = azurerm_resource_group.capps.location
}

output "repos" {
  value = module.services.repositories
}

output "environments" {
  value = module.platform.container_app_environment_id
}


