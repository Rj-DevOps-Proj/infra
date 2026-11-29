output "container_ip" {
  value = docker_container.backend_container.network_data[0].ip_address
}

output "container_name" {
  value = docker_container.backend_container.name
}

output "container_port" {
  value = docker_container.backend_container.ports[0].external
}
