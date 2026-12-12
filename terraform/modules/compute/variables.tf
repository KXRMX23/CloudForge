variable "container_name" {
  description = "Name of the Docker container"
  type        = string
}

variable "container_image" {
  description = "Docker image to deploy"
  type        = string
}

variable "container_port" {
  description = "Host port mapped to the container"
  type        = number
}