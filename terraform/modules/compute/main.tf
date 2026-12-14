resource "docker_image" "app" {
  name         = var.container_image
  keep_locally = true
}

resource "docker_container" "app" {
  name  = var.container_name
  image = docker_image.app.image_id

  ports {
    internal = 80
    external = var.container_port
  }

  networks_advanced {
    name = var.network_name
  }

  mounts {
    target = "/app/data"
    source = var.volume_name
    type   = "volume"
  }
}



