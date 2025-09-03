terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
    }
    local = {
      source  = "hashicorp/local"
    }
  }
}

# Generate the database configuration file
resource "local_file" "db_config" {
  content = <<-EOT
DB_CONFIG = {
    'host': '${var.mysql_host}',
    'user': '${var.mysql_user}',
    'password': '${var.mysql_password}',
    'database': '${var.mysql_database}'
}
EOT
  filename = "${path.module}/db_config.py"
}

# Create Flask App image
resource "docker_image" "flask_app" {
  name = "flask-app-image"
  build {
    context    = "../../"
    dockerfile = "Dockerfile"
  }
}

# Create Flask App container
resource "docker_container" "flask_app" {
  name  = "flask_app"
  image = docker_image.flask_app.image_id
  
  networks_advanced {
    name = var.network_id
  }
  
  ports {
    internal = 5000
    external = var.app_port
  }
  
  # Mount the custom DB config file
  volumes {
    host_path      = local_file.db_config.filename
    container_path = "/app/config/db_config.py"
    read_only      = true
  }
  
  restart = "always"
  
  depends_on = [local_file.db_config]
}
