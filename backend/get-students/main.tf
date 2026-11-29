module "main" {
  source          = "../main"
  container_name  = var.container_name
  image_name      = var.image_name
  container_port  = var.container_port
  dockerfile_path = var.dockerfile_path
}
