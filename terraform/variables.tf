variable "db_password" {
  description = "Admin password for the Postgres server"
  type        = string
  sensitive   = true
}

variable "jwt_secret" {
  description = "Signs Kutt's login tokens"
  type        = string
  sensitive   = true
}

variable "image_tag" {
  description = "0d123c7"
  type        = string
}