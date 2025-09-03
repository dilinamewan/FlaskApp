terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

provider "docker" {
  # For Windows with Docker Desktop - this will use the default connection
}

# Local variables for configuration
locals {
  mysql_root_password = "rootpassword"
  mysql_database      = "mylistdb"
  mysql_user          = "admin"
  mysql_password      = "password"
  app_port            = 5000
}

# Create network
module "network" {
  source = "./modules/network"
  network_name = "flask_mysql_network"
}

# Create MySQL container
module "mysql" {
  source = "./modules/mysql"
  
  network_id          = module.network.network_id
  mysql_root_password = local.mysql_root_password
  mysql_database      = local.mysql_database
  mysql_user          = local.mysql_user
  mysql_password      = local.mysql_password
  
  depends_on = [module.network]
}

# Create Flask App container
module "flask_app" {
  source = "./modules/flask_app"
  
  network_id      = module.network.network_id
  app_port        = local.app_port
  mysql_host      = module.mysql.mysql_container_name
  mysql_user      = local.mysql_user
  mysql_password  = local.mysql_password
  mysql_database  = local.mysql_database
  
  depends_on = [module.mysql]
}

# Output the URL to access the Flask app
output "flask_app_url" {
  value = "http://localhost:${local.app_port}"
  description = "URL to access the Flask application"
}
