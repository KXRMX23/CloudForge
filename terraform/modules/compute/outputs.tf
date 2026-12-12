output "container_name" {
  description = "Name of the created Docker container"
  value       = docker_container.app.name
}

output "container_id" {
  description = "ID of the created Docker container"
  value       = docker_container.app.id
}