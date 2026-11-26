variable "container_name" {
  type        = string
  description = "postgres db container name"
}

variable "image_name" {
  type        = string
  description = "postgres db image:tag"
}

variable "container_port" {
  type        = number
  description = "postgres db container port"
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
