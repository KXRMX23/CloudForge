variable "network_name" {
  description = "Name of the CloudForge Docker network"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR range for the simulated VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR range for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR range for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "internet_gateway_enabled" {
  description = "Whether the simulated public subnet has internet access"
  type        = bool
  default     = true
}