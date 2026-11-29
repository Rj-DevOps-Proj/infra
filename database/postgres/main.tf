resource "docker_image" "postgres" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_volume" "data_volume" {
  name = "postgres-data-volume"
}

resource "docker_container" "postgres_instance" {
  name       = var.container_name
  image      = docker_image.postgres.name
  depends_on = [var.network_name]
  restart    = "on-failure"

  networks_advanced {
    name = var.network_name
  }

  mounts {
    source = docker_volume.data_volume.name
    target = "/var/lib/postgresql"
    type   = "volume"
  }

  ports {
    internal = var.container_port
    external = var.container_port
  }

  env = [
    "POSTGRES_USER=${var.username}",
    "POSTGRES_PASSWORD=${var.password}",
    "POSTGRES_DB=${var.db_name}"
  ]
}
