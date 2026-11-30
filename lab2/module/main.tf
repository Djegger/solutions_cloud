resource "docker_image" "nginx" {
  name         = var.image
  keep_locally = false
}

resource "docker_container" "nginx" {
  count = var.container_count

  name       = "${var.name_prefix}-${count.index}"
  image      = docker_image.nginx.image_id
  memory     = var.memory
  privileged = var.privileged

  ports {
    internal = var.internal_port
    external = var.start_port + count.index
  }
}
