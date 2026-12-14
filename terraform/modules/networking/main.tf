resource "docker_network" "app_network" {
  name   = var.network_name
  driver = "bridge"
}

locals {
  vpc = {
    cidr_block = var.vpc_cidr
    name       = "cloudforge-vpc"
  }

  subnets = {
    public = {
      cidr_block = var.public_subnet_cidr
      type       = "public"
    }

    private = {
      cidr_block = var.private_subnet_cidr
      type       = "private"
    }
  }

  routing = {
    public_route = {
      destination = "0.0.0.0/0"
      target      = var.internet_gateway_enabled ? "internet_gateway" : "none"
    }

    private_route = {
      destination = "10.0.0.0/16"
      target      = "local"
    }
  }
}