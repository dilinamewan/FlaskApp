terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
    }
  }
}

# Create MySQL container
resource "docker_image" "mysql" {
  name         = "mysql:8.0"
  keep_locally = true
}

resource "docker_container" "mysql" {
  name  = "mysql_db"
  image = docker_image.mysql.image_id
  
  env = [
    "MYSQL_ROOT_PASSWORD=${var.mysql_root_password}",
    "MYSQL_DATABASE=${var.mysql_database}",
    "MYSQL_USER=${var.mysql_user}",
    "MYSQL_PASSWORD=${var.mysql_password}"
  ]
  
  networks_advanced {
    name = var.network_id
  }
  
  volumes {
    container_path = "/var/lib/mysql"
    # Using a named volume for persistence
    volume_name    = docker_volume.mysql_data.name
  }
  
  healthcheck {
    test         = ["CMD", "mysqladmin", "ping", "-h", "localhost", "-u", "root", "-p${var.mysql_root_password}"]
    interval     = "5s"
    timeout      = "3s"
    start_period = "30s"
    retries      = 3
  }
  
  restart = "always"
}

resource "docker_volume" "mysql_data" {
  name = "mysql_data_volume"
}
