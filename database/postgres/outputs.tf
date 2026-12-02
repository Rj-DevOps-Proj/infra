output "postgres_container_name" {
  value = docker_container.postgres_instance.name
}

output "postgres_container_port" {
  value = docker_container.postgres_instance.ports[0].external
}

output "network_name" {
  value = docker_container.postgres_instance.network_data[0].network_name
}

output "postgres_container_ip" {
  value = docker_container.postgres_instance.network_data[0].ip_address
}
