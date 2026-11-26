# App Container
container_name  = "school-api-getStudents"
container_port  = 5002
image_name      = "get-students:latest"
dockerfile_path = "/home/f-society/Desktop/Project/DevOps-Project/Dev/Backend/get-students"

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

