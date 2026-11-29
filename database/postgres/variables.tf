variable "container_name" {
  type        = string
  description = "postgres container name"
}

variable "image_name" {
  type        = string
  description = "postgres image name"
}

variable "container_port" {
  type        = number
  description = "postgres container port"
}

variable "network_name" {
  type        = string
  description = "the network name"
}

variable "username" {
  type        = string
  description = "postgres db username"
}

variable "password" {
  type        = string
  description = "postgres db password"
  sensitive   = true
}
variable "db_name" {
  type        = string
  description = "the database name"
}
