resource "docker_image" "backend_image" {
  name         = var.image_name
  keep_locally = true
  build {
    context    = var.dockerfile_path
    dockerfile = "Dockerfile"
    tag        = ["latest"]
  }
}

resource "docker_container" "backend_container" {
  name       = var.container_name
  image      = docker_image.backend_image.name
  depends_on = [var.postgres_container_name]
  restart    = "on-failure"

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

  healthcheck {
    test     = ["CMD", "curl", "-f", "localhost:${var.container_port}/health"]
    interval = "30s"
    timeout  = "1m"
  }

}
