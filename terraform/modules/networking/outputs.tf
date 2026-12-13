output "network_id" {
  description = "ID of the CloudForge Docker network"
  value       = docker_network.app_network.id
}

output "network_name" {
  description = "Name of the CloudForge Docker network"
  value       = docker_network.app_network.name
}

output "vpc_cidr" {
  description = "CIDR range of the simulated VPC"
  value       = var.vpc_cidr
}

output "public_subnet_cidr" {
  description = "CIDR range of the public subnet"
  value       = var.public_subnet_cidr
}

output "private_subnet_cidr" {
  description = "CIDR range of the private subnet"
  value       = var.private_subnet_cidr
}

output "internet_gateway_enabled" {
  description = "Whether internet access is enabled for the simulated public subnet"
  value       = var.internet_gateway_enabled
}