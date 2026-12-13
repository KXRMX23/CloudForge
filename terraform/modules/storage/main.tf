resource "docker_volume" "app_data" {
  name = var.volume_name
}