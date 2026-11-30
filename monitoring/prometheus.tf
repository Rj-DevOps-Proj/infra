resource "docker_image" "prometheus" {
  name         = var.prometheus_image_name
  keep_locally = true
}

resource "docker_volume" "prometheus_data" {
  name = "prometheus_data"
}

resource "docker_container" "prometheus" {
  name    = var.prometheus_container_name
  image   = docker_image.prometheus.name
  restart = "unless-stopped"

  ports {
    internal = var.prometheus_container_port
    external = var.prometheus_container_port
  }

  networks_advanced {
    name = var.network_name
  }

  volumes {
    host_path      = abspath("${path.module}/${var.prometheus_config_file}")
    container_path = "/etc/prometheus/prometheus.yml"
    read_only      = true
  }

  volumes {
    volume_name    = docker_volume.prometheus_data.name
    container_path = "/prometheus"
  }

  command = [
    "--config.file=/etc/prometheus/prometheus.yml",
    "--storage.tsdb.path=/prometheus",
  ]
}
