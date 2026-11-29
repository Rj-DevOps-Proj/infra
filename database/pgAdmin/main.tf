resource "docker_image" "pgadmin" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_volume" "data_volume" {
  name = "pgadmin-data-volume"
}

resource "docker_container" "pgadmin_instance" {
  image      = docker_image.pgadmin.name
  name       = var.container_name
  depends_on = [var.network_name]
  
  networks_advanced {
    name = var.network_name
  }

  mounts {
    source = docker_volume.data_volume.name
    target = "/var/lib/pgadmin"
    type   = "volume"
  }

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  env = [
    "PGADMIN_DEFAULT_EMAIL=${var.email}",
    "PGADMIN_DEFAULT_PASSWORD=${var.password}",
  ]
}



