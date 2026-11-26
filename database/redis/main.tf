resource "docker_image" "redis" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_container" "redis_instance" {
  name  = var.container_name
  image = docker_image.redis.name

  restart = "unless-stopped"

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = var.container_port
    external = var.container_port
  }

  env = [
    "REDIS_PASSWORD=${var.password}",
  ]

  command = [
    "redis-server",
    "--bind", "127.0.0.1",
    "--requirepass", "${var.password}"
  ]

  provisioner "local-exec" {
    command = <<-EOT
      docker exec ${self.name} redis-cli -a ${var.password} config set protected-mode no
      docker exec ${self.name} redis-cli -a ${var.password} config set appendonly yes
      docker exec ${self.name} redis-cli -a ${var.password} config set save 900 1
      docker exec ${self.name} redis-cli -a ${var.password} config set save 300 10
      docker exec ${self.name} redis-cli -a ${var.password} config set save 60 10000
    EOT

    when = create
  }
}
