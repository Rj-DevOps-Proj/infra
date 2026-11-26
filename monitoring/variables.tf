# MongoDB Exporter
variable "mongodb_exporter_container_name" {
  type        = string
  description = "the mongodb exporter container name"
}

variable "mongodb_exporter_image" {
  type        = string
  description = "the mongodb exporter image:tag"
}

variable "mongodb_exporter_port" {
  type        = number
  description = "the mongodb exporter internal & external ports"
}

# MongoDB
variable "mongodb_container_name" {
  type        = string
  description = "the mongodb container name"
}

variable "mongodb_container_port" {
  type        = number
  description = "the mongodb internal & external ports"
}

# Prometheus
variable "prometheus_container_name" {
  type        = string
  description = "the prometheus container name"
}

variable "prometheus_image_name" {
  type        = string
  description = "the prometheus image:tag"
}

variable "prometheus_container_port" {
  type        = number
  description = "the prometheus container port"
}

variable "prometheus_config_file" {
  type        = string
  description = "the prometheus config file"
}

# Grafana
variable "grafana_container_name" {
  type        = string
  description = "the grafana container name"
}

variable "grafana_image_name" {
  type        = string
  description = "the grafana image:tag"
}

variable "grafana_container_port" {
  type        = number
  description = "the grafana container port"
}

# Network
variable "network_name" {
  type        = string
  description = "the network name"
}
