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

# postgresDB variables
variable "postgres_container_name" {
  type        = string
  description = "postgres container name"
}

variable "postgres_image_name" {
  type        = string
  description = "postgres image:tag"
}

variable "postgres_container_port" {
  type        = number
  description = "postgres internal & external ports"
}

# postgresDB credentials
variable "username" {
  type        = string
  description = "postgres username"
}

variable "password" {
  type        = string
  description = "postgres password"
  sensitive   = true
}

variable "db_name" {
  type        = string
  description = "postgres database name"
}

# Network variables
variable "network_name" {
  type        = string
  description = "the network name"
}