variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_group_location" {
  description = "Azure region for the log workspace and identity"
  type        = string
}

variable "registry_id" {
  description = "ID of the container registry, used for the AcrPull role"
  type        = string
}

variable "registry_login_server" {
  description = "Address of the container registry"
  type        = string
}

variable "image_tag" {
  description = "Git SHA of the Kutt image to run"
  type        = string
}

variable "db_host" {
  description = "Address of the Postgres server"
  type        = string
}

variable "db_name" {
  description = "Name of the database"
  type        = string
}

variable "db_user" {
  description = "Username for Postgres"
  type        = string
}

variable "db_password" {
  description = "Password for Postgres"
  type        = string
  sensitive   = true
}

variable "jwt_secret" {
  description = "Signs Kutt's login tokens"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags for the resources"
  type        = map(string)
}