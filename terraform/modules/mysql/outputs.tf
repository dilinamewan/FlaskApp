# MySQL module outputs
output "mysql_container_name" {
  description = "Name of the MySQL container"
  value       = docker_container.mysql.name
}

output "mysql_container_id" {
  description = "ID of the MySQL container"
  value       = docker_container.mysql.id
}
