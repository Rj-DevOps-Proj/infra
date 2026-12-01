terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }

  backend "http" {
    address        = "https://gitlab.com/api/v4/projects/${var.gitlab_project_id}/terraform/state/${var.tfstate_name}"
    lock_address   = "https://gitlab.com/api/v4/projects/${var.gitlab_project_id}/terraform/state/${var.tfstate_name}/lock"
    unlock_address = "https://gitlab.com/api/v4/projects/${var.gitlab_project_id}/terraform/state/${var.tfstate_name}/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"

  registry_auth {
    address     = "registry-1.docker.io"
    config_file = pathexpand("~/.docker/config.json")
  }
}
