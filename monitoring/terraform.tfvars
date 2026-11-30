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
