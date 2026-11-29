output "container" {
  value = "${module.main.container_name} : ${module.main.container_port}"
}

output "container_ip" {
  value = module.main.container_ip
}
