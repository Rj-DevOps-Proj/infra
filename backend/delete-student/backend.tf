terraform {
  backend "http" {
    address        = "https://gitlab.com/api/v4/projects/64202126/terraform/state/delete-student.tfstate"
    lock_address   = "https://gitlab.com/api/v4/projects/64202126/terraform/state/delete-student.tfstate/lock"
    unlock_address = "https://gitlab.com/api/v4/projects/64202126/terraform/state/delete-student.tfstate/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = 5
    retry_wait_max = 60
  }
}
