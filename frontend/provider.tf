terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }

  backend "http" {
    address        = "https://gitlab.com/api/v4/projects/64202126/terraform/state/frontend.tfstate"
    lock_address   = "https://gitlab.com/api/v4/projects/64202126/terraform/state/frontend.tfstate/lock"
    unlock_address = "https://gitlab.com/api/v4/projects/64202126/terraform/state/frontend.tfstate/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = 5
    retry_wait_max = 60
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"

  registry_auth {
    address     = "registry-1.docker.io"
    config_file = pathexpand("~/.docker/config.json")
  }
}
