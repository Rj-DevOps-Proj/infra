output "container" {
  value = "${docker_container.frontend_container.name} : ${docker_container.frontend_container.ports[0].external}"
}

output "container_ip" {
  value = docker_container.frontend_container.network_data[0].ip_address
}
