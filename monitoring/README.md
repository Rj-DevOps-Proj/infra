# Prometheus and Grafana monitoring

This Terraform configuration runs Prometheus, Grafana, `postgres_exporter`, and
cAdvisor on the existing `devops-network` Docker network.

## Metrics included

- Four Python APIs: request totals/rates and response-time percentiles, scraped
  from each service's `/metrics` endpoint.
- PostgreSQL: exporter metrics, including the number of user tables in the
  configured database.
- Docker containers: CPU, memory, and filesystem write throughput from
  cAdvisor. Host disk occupancy and PostgreSQL database size are also shown.
- Prometheus self-monitoring.

The Grafana dashboard and Prometheus datasource are provisioned automatically.
Open Grafana at `http://localhost:3000` and select **Microservices &
Infrastructure** in the **Infrastructure** folder. Prometheus is available at
`http://localhost:9090`.

## Requirements and setup

1. The four API containers, PostgreSQL, and the monitoring containers must share
   the configured Docker network.
2. The four Flask API sources expose Prometheus metrics at `/metrics`. Rebuild
   and recreate the API containers after updating their source/dependencies;
   existing containers continue returning 404 until they run the rebuilt
   images. The middleware exports `http_requests_total` and
   `http_request_duration_seconds` histogram series.
3. Supply the PostgreSQL password when applying Terraform; it is intentionally
   not duplicated in this directory's variable file:

   ```sh
   cd monitoring
   terraform apply -var='postgres_password=your-database-password'
   ```

   The password is passed to the exporter as a container environment variable
   and is stored in Terraform state. Protect the state accordingly.
4. cAdvisor reads host filesystem and Docker runtime paths to collect container
   resource metrics. It runs privileged for host visibility; its host port is
   `8081` (the frontend already uses `8080`). The PostgreSQL exporter is
   available on port `9187`.

The dashboard uses the service labels configured in `prometheus.yml` and
filters cAdvisor samples to containers with an image label.
Host disk panels show physical host devices; cAdvisor does not expose
per-container writable-layer capacity for this Docker storage backend.
