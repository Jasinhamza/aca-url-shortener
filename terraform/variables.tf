variable "db_password" {
  description = "Admin password for the Postgres server"
  type        = string
  sensitive   = true
}