# Prometheus container
prometheus_container_name = "prometheus"
prometheus_container_port = 9090
prometheus_image_name     = "prom/prometheus:latest"
prometheus_config_file    = "prometheus.yml"

# Grafana container
grafana_container_name = "grafana"
grafana_image_name     = "grafana/grafana:latest"
grafana_container_port = 3000

# Network
network_name = "devops-network"

# PostgreSQL exporter
postgres_exporter_container_name = "postgres-exporter"
postgres_exporter_image_name     = "prometheuscommunity/postgres-exporter:latest"
postgres_exporter_port           = 9187
postgres_container_name          = "database"
postgres_container_port          = 5432
postgres_database                = "students"
postgres_username                = "fsociety"
postgres_password                = "1920fsocietyxxx"

# cAdvisor
cadvisor_container_name = "cadvisor"
cadvisor_image_name     = "ghcr.io/google/cadvisor:v0.61.1"
cadvisor_port           = 8080
cadvisor_external_port  = 8081
