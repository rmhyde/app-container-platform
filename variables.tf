variable "github_org" {
  type = string
}

variable "project_name" {
  type        = string
  default     = "capps-project"
  description = "Project name for the container apps resources"
}

variable "location" {
  type        = string
  default     = "uksouth"
  description = "Location/Region for resources to be created in"
}
