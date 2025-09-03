# Flask App module outputs
output "flask_container_id" {
  description = "ID of the Flask app container"
  value       = docker_container.flask_app.id
}

output "flask_container_name" {
  description = "Name of the Flask app container"
  value       = docker_container.flask_app.name
}
