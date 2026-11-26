# MongoDB container
mongodb_container_name = "mongodb"
mongodb_container_port = 27017

# Mongodb exporter container
mongodb_exporter_image          = "percona/mongodb_exporter:0.44.0"
mongodb_exporter_container_name = "mongodb-exporter"
mongodb_exporter_port           = 9216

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
network_name = "backend-network"
