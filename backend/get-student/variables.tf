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

variable "dockerfile_path" {
  type        = string
  description = "the dockerfile location path"
}
