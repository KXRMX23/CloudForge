module "compute" {
  source = "../../modules/compute"

  container_name  = var.container_name
  container_image = var.container_image
  container_port  = var.container_port
}