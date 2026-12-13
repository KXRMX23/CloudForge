output "volume_name" {
  description = "Name of the created Docker volume"
  value       = docker_volume.app_data.name
}

output "volume_id" {
  description = "ID of the created Docker volume"
  value       = docker_volume.app_data.id
}