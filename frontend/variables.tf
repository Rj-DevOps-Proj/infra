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

# Tfstate variables
variable "gitlab_project_id" {
  type        = string
  description = "GitLab project ID for storing Terraform state"
}

variable "tfstate_name" {
  type        = string
  description = "Terraform state name"
}
