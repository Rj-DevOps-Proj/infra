resource "docker_image" "cadvisor" {
  name         = var.cadvisor_image_name
  keep_locally = true
}

resource "docker_container" "cadvisor" {
  name       = var.cadvisor_container_name
  image      = docker_image.cadvisor.name
  restart    = "unless-stopped"
  privileged = true

  ports {
    internal = var.cadvisor_port
    external = var.cadvisor_external_port
  }

  networks_advanced {
    name = var.network_name
  }

  volumes {
    host_path      = "/"
    container_path = "/rootfs"
    read_only      = true
  }

  volumes {
    host_path      = "/var/run"
    container_path = "/var/run"
    read_only      = true
  }

  volumes {
    host_path      = "/sys"
    container_path = "/sys"
    read_only      = true
  }

  volumes {
    host_path      = "/var/lib/docker"
    container_path = "/var/lib/docker"
    read_only      = true
  }

  volumes {
    host_path      = "/dev/disk"
    container_path = "/dev/disk"
    read_only      = true
  }

  devices {
    host_path      = "/dev/kmsg"
    container_path = "/dev/kmsg"
    permissions    = "r"
  }
}
