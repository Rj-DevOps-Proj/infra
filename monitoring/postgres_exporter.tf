resource "docker_image" "postgres_exporter" {
  name         = var.postgres_exporter_image_name
  keep_locally = true
}

resource "docker_container" "postgres_exporter" {
  name    = var.postgres_exporter_container_name
  image   = docker_image.postgres_exporter.name
  restart = "unless-stopped"

  ports {
    internal = var.postgres_exporter_port
    external = var.postgres_exporter_port
  }

  networks_advanced {
    name = var.network_name
  }

  volumes {
    host_path      = abspath("${path.module}/postgres_exporter/queries.yaml")
    container_path = "/etc/postgres_exporter/queries.yaml"
    read_only      = true
  }

  command = ["--extend.query-path=/etc/postgres_exporter/queries.yaml"]

  env = [
    "DATA_SOURCE_URI=${var.postgres_container_name}:${var.postgres_container_port}/${var.postgres_database}?sslmode=disable",
    "DATA_SOURCE_USER=${var.postgres_username}",
    "DATA_SOURCE_PASS=${var.postgres_password}",
  ]
}
