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

# PostgreSQL exporter
variable "postgres_exporter_container_name" {
  type        = string
  description = "the PostgreSQL exporter container name"
}

variable "postgres_exporter_image_name" {
  type        = string
  description = "the PostgreSQL exporter image:tag"
}

variable "postgres_exporter_port" {
  type        = number
  description = "the PostgreSQL exporter container port"
}

variable "postgres_container_name" {
  type        = string
  description = "the PostgreSQL container name"
}

variable "postgres_container_port" {
  type        = number
  description = "the PostgreSQL container port"
}

variable "postgres_database" {
  type        = string
  description = "the PostgreSQL database to monitor"
}

variable "postgres_username" {
  type        = string
  description = "the PostgreSQL exporter username"
}

variable "postgres_password" {
  type        = string
  description = "the PostgreSQL exporter password"
  sensitive   = true
}

# cAdvisor
variable "cadvisor_container_name" {
  type        = string
  description = "the cAdvisor container name"
}

variable "cadvisor_image_name" {
  type        = string
  description = "the cAdvisor image:tag"
}

variable "cadvisor_port" {
  type        = number
  description = "the cAdvisor container port"
}

variable "cadvisor_external_port" {
  type        = number
  description = "the host port exposed by cAdvisor"
}
