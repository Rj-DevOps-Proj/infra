# Application container variables
variable "container_name" {
  type        = string
  description = "frontend container name"
}

variable "image_name" {
  type        = string
  description = "the app image name"
}

variable "container_port" {
  type        = number
  description = "frontend external port"
}

# Network variables
variable "network_name" {
  type        = string
  description = "the network name"
}

variable "app_version" {
  type        = string
  description = "the tag version"
}