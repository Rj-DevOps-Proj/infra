output "redis_container_name" {
  value = docker_container.redis_instance.name
}

output "redis_container_port" {
  value = docker_container.redis_instance.ports[0].external
}

output "network_name" {
  value = docker_container.redis_instance.network_data[0].network_name
}

output "redis_container_ip" {
  value = docker_container.redis_instance.network_data[0].ip_address
}
