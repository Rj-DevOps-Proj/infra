# MongoDB Exporter
resource "docker_image" "mongodb_exporter" {
  name         = var.mongodb_exporter_image
  keep_locally = true
}

resource "docker_container" "mongodb_exporter" {
  name    = var.mongodb_exporter_container_name
  image   = docker_image.mongodb_exporter.name
  restart = "unless-stopped"
  ports {
    internal = var.mongodb_exporter_port
    external = var.mongodb_exporter_port
  }
  networks_advanced {
    name = var.network_name
  }
  env = [
    "MONGODB_URI=mongodb://${var.mongodb_container_name}:${var.mongodb_container_port}",
    "COLLECT_ALL=true",
  ]
}

