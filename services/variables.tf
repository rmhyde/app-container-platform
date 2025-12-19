variable "github_org" {
  type        = string
  description = "The name of the github project"
}

variable "resource_group_name" {
  type     = string
  nullable = false
}

variable "location" {
  type        = string
  description = "Location/Region for resources to be created in"
}
