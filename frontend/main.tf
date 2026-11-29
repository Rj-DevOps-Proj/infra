resource "docker_image" "frontend_image" {
  name         = var.image_name
  keep_locally = true
  build {
    context    = var.dockerfile_path
    dockerfile = "Dockerfile"
    tag        = ["latest"]
  }
}

resource "docker_container" "frontend_container" {
  name       = var.container_name
  image      = docker_image.frontend_image.name
  restart    = "on-failure"

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = 80
    external = var.container_port
  }

  healthcheck {
    test     = ["CMD", "wget", "-q", "-O", "/dev/null", "http://127.0.0.1/"]
    interval = "30s"
    timeout  = "1m"
  }

}
