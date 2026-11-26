# App Container
container_name  = "school-api-getStudent"
container_port  = 5001
image_name      = "get-student:latest"
dockerfile_path = "/home/f-society/Desktop/DevOps/backend/GetOneStudent"

# Postgres container
postgres_image_name     = "postgres:latest"
postgres_container_name = "database"
postgres_container_port = 5432

# PostgresDB credentials
db_name = "students"

# PostgresDB credentials
username = "fsociety"
password = "1920fsocietyxxx"

# Network
network_name = "devops-network"

