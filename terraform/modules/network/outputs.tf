# Network module outputs
output "network_id" {
  description = "ID of the created Docker network"
  value       = docker_network.flask_network.id
}
