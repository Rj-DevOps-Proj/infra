variable "container_name" {
  type        = string
  description = "postgres client container name"
}

variable "image_name" {
  type        = string
  description = "postgres client image:tag"
}

variable "internal_port" {
  type        = number
  description = "postgres client internal port"
}

variable "external_port" {
  type        = number
  description = "postgres client external port"
}

variable "network_name" {
  type        = string
  description = "the network name"
}

variable "email" {
  type        = string
  description = "postgres client email"
}

variable "password" {
  type        = string
  description = "postgres client password"
  sensitive   = true
}
