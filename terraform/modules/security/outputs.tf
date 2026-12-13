output "security_group_name" {
  description = "Name of the simulated security group"
  value       = local.security_group_name
}

output "ingress_rules" {
  description = "Inbound traffic rules"
  value       = local.ingress_rules
}

output "egress_rules" {
  description = "Outbound traffic rules"
  value       = local.egress_rules
}