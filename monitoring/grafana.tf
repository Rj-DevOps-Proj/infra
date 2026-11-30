resource "docker_image" "grafana" {
  name         = var.grafana_image_name
  keep_locally = true
}

resource "docker_volume" "grafana_data" {
  name = "grafana_data"
}

resource "docker_container" "grafana" {
  name    = var.grafana_container_name
  image   = docker_image.grafana.name
  restart = "unless-stopped"

  ports {
    internal = var.grafana_container_port
    external = var.grafana_container_port
  }

  networks_advanced {
    name = var.network_name
  }

  volumes {
    volume_name    = docker_volume.grafana_data.name
    container_path = "/var/lib/grafana"
  }

  volumes {
    host_path      = abspath("${path.module}/grafana/provisioning")
    container_path = "/etc/grafana/provisioning"
    read_only      = true
  }

  volumes {
    host_path      = abspath("${path.module}/grafana/dashboards")
    container_path = "/var/lib/grafana/dashboards"
    read_only      = true
  }
}
