terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }

  backend "local" {
    path = "./TFstate/terraform.tfstate"
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}
