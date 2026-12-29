variable "name" {
  description = "Name of Postgres server"
  type        = string
}

variable "resource_group_name" {
  description = "Name of resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the server"
  type        = string
}

variable "administrator_login" {
  description = "Name of admin login"
  type        = string
}

variable "administrator_password" {
  description = "Password for admin"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
}