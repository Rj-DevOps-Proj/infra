output "pgadmin_container_name" {
  value = docker_container.pgadmin_instance.name
}

output "pgadmin_container_port" {
  value = docker_container.pgadmin_instance.ports[0].external
}

output "network_name" {
  value = docker_container.pgadmin_instance.network_data[0].network_name
}

output "pgadmin_container_ip" {
  value = docker_container.pgadmin_instance.network_data[0].ip_address
}
