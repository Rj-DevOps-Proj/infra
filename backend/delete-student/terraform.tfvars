# App Container
container_name  = "school-api-deleteStudent"
container_port  = 5004
image_name      = "delete-student:latest"
dockerfile_path = "/home/f-society/Desktop/Project/DevOps-Project/Dev/Backend/delete-student"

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

