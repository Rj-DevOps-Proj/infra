terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }

  backend "http" {
    address        = "https://gitlab.com/api/v4/projects/64202126/terraform/state/terraform.tfstate"
    lock_address   = "https://gitlab.com/api/v4/projects/64202126/terraform/state/terraform.tfstate/lock"
    unlock_address = "https://gitlab.com/api/v4/projects/64202126/terraform/state/terraform.tfstate/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    username       = "medrj"
    password       = "glpat-1TkpU8tkRzxB6hz4EbyKlWM6MQpvOjEKdTplbWtsNQ8.01.170shkieo"    
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"

  registry_auth {
    address     = "registry-1.docker.io"
    config_file = pathexpand("~/.docker/config.json")
  }
}
