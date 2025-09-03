# MySQL module variables
variable "network_id" {
  description = "ID of the Docker network"
  type        = string
}

variable "mysql_root_password" {
  description = "Root password for MySQL"
  type        = string
}

variable "mysql_database" {
  description = "Database name for MySQL"
  type        = string
}

variable "mysql_user" {
  description = "Username for MySQL"
  type        = string
}

variable "mysql_password" {
  description = "Password for MySQL user"
  type        = string
}
