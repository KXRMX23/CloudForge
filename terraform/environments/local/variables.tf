variable "container_name" {
  description = "Name of the CloudForge container"
  type        = string
  default     = "cloudforge-app"
}

variable "container_image" {
  description = "Docker image for CloudForge"
  type        = string
  default     = "nginx:latest"
}

variable "container_port" {
  description = "Application port"
  type        = number
  default     = 8080
}

variable "network_name" {
  description = "Name of the CloudForge Docker network"
  type        = string
  default     = "cloudforge-network"
}

variable "volume_name" {
  description = "Name of the CloudForge storage volume"
  type        = string
  default     = "cloudforge-data"
}

