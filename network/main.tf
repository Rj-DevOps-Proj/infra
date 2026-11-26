resource "docker_network" "network" {
  attachable      = true
  name            = var.network_name
}