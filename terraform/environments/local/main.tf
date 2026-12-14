module "compute" {
  source = "../../modules/compute"

  container_name  = var.container_name
  container_image = var.container_image
  container_port  = var.container_port
  network_name    = module.networking.network_name
  volume_name     = module.storage.volume_name
}

module "networking" {
  source = "../../modules/networking"

  network_name = var.network_name
}

module "security" {
  source      = "../../modules/security"
  environment = "local"
}

module "storage" {
  source      = "../../modules/storage"
  volume_name = var.volume_name
}