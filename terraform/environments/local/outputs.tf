output "container_name" {
  description = "Name of the CloudForge Docker container"
  value       = docker_container.app.name
}

output "container_image" {
  description = "Docker image used by the CloudForge container"
  value       = docker_image.app.name
}

output "application_port" {
  description = "Host port mapped to the application"
  value       = var.container_port
}