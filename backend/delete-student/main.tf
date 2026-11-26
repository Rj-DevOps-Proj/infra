resource "docker_image" "backend_image" {
  name         = var.image_name
  keep_locally = true
  build {
    context    = var.dockerfile_path
    dockerfile = "Dockerfile"
  }
}

resource "docker_container" "backend_container" {
  name    = var.container_name
  image   = docker_image.backend_image.name
  restart = "unless-stopped"
  env = [
    "DATABASE_URL=postgresql://${var.username}:${var.password}@${var.postgres_container_name}:${var.postgres_container_port}/${var.db_name}",
  ]

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = var.container_port
    external = var.container_port
  }

  depends_on = [var.postgres_container_name]
}
