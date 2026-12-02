# Application container variables
variable "container_name" {
  type        = string
  description = "postgres container name"
}

variable "image_name" {
  type        = string
  description = "the app image:tag"
}

variable "container_port" {
  type        = number
  description = "postgres internal & external ports"
}

variable "app_version" {
  type        = string
  description = "the tag version"
}
