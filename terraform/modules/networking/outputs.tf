output "network_id" {
  description = "ID of the CloudForge Docker network"
  value       = docker_network.app_network.id
}

output "network_name" {
  description = "Name of the CloudForge Docker network"
  value       = docker_network.app_network.name
}