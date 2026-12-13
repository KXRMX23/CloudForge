output "container_name" {
  description = "Name of the CloudForge Docker container"
  value       = module.compute.container_name
}

output "container_id" {
  description = "ID of the CloudForge Docker container"
  value       = module.compute.container_id
}

output "application_port" {
  description = "Host port mapped to the application"
  value       = var.container_port
}

output "network_name" {
  description = "Name of the CloudForge Docker network"
  value       = module.networking.network_name
}

output "network_id" {
  description = "ID of the CloudForge Docker network"
  value       = module.networking.network_id
}

output "vpc_cidr" {
  description = "CIDR range of the simulated VPC"
  value       = module.networking.vpc_cidr
}

output "public_subnet_cidr" {
  description = "CIDR range of the public subnet"
  value       = module.networking.public_subnet_cidr
}

output "private_subnet_cidr" {
  description = "CIDR range of the private subnet"
  value       = module.networking.private_subnet_cidr
}

output "internet_gateway_enabled" {
  description = "Internet access setting for the simulated public subnet"
  value       = module.networking.internet_gateway_enabled
}

output "volume_name" {
  description = "Name of the CloudForge storage volume"
  value       = module.storage.volume_name
}

output "volume_id" {
  description = "ID of the CloudForge storage volume"
  value       = module.storage.volume_id
}