# Global variables
variable "mysql_root_password" {
  description = "Root password for MySQL"
  type        = string
  default     = "rootpassword"
}

variable "mysql_database" {
  description = "Database name for MySQL"
  type        = string
  default     = "mylistdb"
}

variable "mysql_user" {
  description = "Username for MySQL"
  type        = string
  default     = "admin"
}

variable "mysql_password" {
  description = "Password for MySQL user"
  type        = string
  default     = "password"
}

variable "app_port" {
  description = "Port to expose the Flask app"
  type        = number
  default     = 5000
}
