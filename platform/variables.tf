variable "resource_group_name" {
  type     = string
  nullable = false
}

variable "location" {
  type        = string
  description = "Location/Region for resources to be created in"
  nullable    = false
}

variable "project_name" {
  type     = string
  nullable = false
}
