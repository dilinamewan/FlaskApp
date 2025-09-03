terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
    }
  }
}

# Create an isolated Docker network
resource "docker_network" "flask_network" {
  name   = var.network_name
  driver = "bridge"
}
