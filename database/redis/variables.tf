variable "container_name" {
  type        = string
  description = "redis container name"
}

variable "image_name" {
  type        = string
  description = "redis image:tag"
}

variable "container_port" {
  type        = number
  description = "redis container port"
}

variable "network_name" {
  type        = string
  description = "the network name"
}

variable "password" {
  type        = string
  description = "the Redis password"
}
