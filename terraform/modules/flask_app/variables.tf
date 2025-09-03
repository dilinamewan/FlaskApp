# Flask App module variables
variable "network_id" {
  description = "ID of the Docker network"
  type        = string
}

variable "app_port" {
  description = "Port to expose the Flask app"
  type        = number
}

variable "mysql_host" {
  description = "MySQL host name"
  type        = string
}

variable "mysql_user" {
  description = "MySQL username"
  type        = string
}

variable "mysql_password" {
  description = "MySQL password"
  type        = string
}

variable "mysql_database" {
  description = "MySQL database name"
  type        = string
}
