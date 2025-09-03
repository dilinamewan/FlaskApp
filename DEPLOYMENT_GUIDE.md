# Flask App Deployment Guide with Docker and Terraform

This comprehensive guide provides detailed instructions for deploying the Flask list application using Docker and Terraform. The deployment includes a MySQL database and a Python Flask application, all managed through Infrastructure as Code (IaC).

## Prerequisites

Before you begin, ensure you have the following installed:
- Docker Desktop or Rancher Desktop
- Terraform (version 1.0.0 or higher)
- PowerShell or Command Prompt

## Option 1: Deploying with Docker Compose (Recommended)

Docker Compose provides the simplest way to deploy the application with proper service dependencies.

### Step 1: Prepare the Environment

1. Start Docker Desktop
2. Open PowerShell
3. Navigate to the project directory:
   ```powershell
   cd D:\Linux\FlaskApp
   ```

### Step 2: Deploy the Application

Run the following command to start all services:

```powershell
docker-compose up -d
```

This command:
- Creates an isolated Docker network
- Pulls and starts a MySQL 8.0 container
- Builds and starts the Flask application container
- Sets up proper networking between containers
- Configures database connection parameters
- Exposes the application on port 5000

### Step 3: Verify Deployment

Check that both containers are running correctly:

```powershell
docker-compose ps
```

You should see both `mysql_db` and `flask_app` containers with "Up" status.

### Step 4: Access the Application

Open your web browser and navigate to:
- http://localhost:5000 - Welcome page
- http://localhost:5000/add - Add items to the list
- http://localhost:5000/show - View all items in the list

### Step 5: Stop and Clean Up

When finished, stop and remove all containers:

```powershell
docker-compose down
```

To remove volumes and networks as well:

```powershell
docker-compose down -v
```

## Option 2: Deploying with Terraform

Terraform provides infrastructure as code capabilities for more sophisticated deployments.

### Step 1: Prepare the Environment

1. Start Docker Desktop
2. Open PowerShell
3. Navigate to the Terraform directory:
   ```powershell
   cd D:\Linux\FlaskApp\terraform
   ```

### Step 2: Initialize Terraform

Initialize the Terraform working directory:

```powershell
terraform init
```

### Step 3: Preview Deployment Plan

Generate and review an execution plan:

```powershell
terraform plan
```

This shows what resources will be created without actually making any changes.

### Step 4: Deploy the Infrastructure

Apply the Terraform configuration:

```powershell
terraform apply
```

Type `yes` when prompted to confirm deployment.

The deployment process:
- Creates a Docker network named `flask_mysql_network`
- Pulls and runs MySQL 8.0 container with proper configuration
- Creates a volume for MySQL data persistence
- Builds and deploys the Flask application container
- Configures database connection
- Maps port 5000 to access the Flask app

### Step 5: Access the Application

Open your web browser and navigate to:
- http://localhost:5000 - Welcome page
- http://localhost:5000/add - Add items to the list
- http://localhost:5000/show - View all items in the list

### Step 6: Clean Up Resources

When finished, destroy all created resources:

```powershell
terraform destroy
```

Type `yes` when prompted to confirm.

## Troubleshooting Common Issues

### MySQL Connection Error
If the Flask app fails to connect to MySQL:
1. Check that both containers are running: `docker ps`
2. Ensure the MySQL container is healthy: `docker inspect mysql_db | grep Health`
3. Verify the database configuration in `config/db_config.py`
4. Check MySQL logs: `docker logs mysql_db`

### Docker Connection Issues
If Terraform can't connect to Docker:
1. Ensure Docker Desktop is running
2. Check Docker Engine API settings:
   - Open Docker Desktop Settings
   - Go to "Docker Engine"
   - Add `"hosts": ["tcp://0.0.0.0:2375", "npipe://"]` to the JSON configuration
   - Click "Apply & Restart"

### Port Conflicts
If port 5000 is already in use:
1. Modify the port mapping in `docker-compose.yml` or in Terraform's `main.tf`
2. Use a different port: `"5001:5000"` (access via http://localhost:5001)

## Architecture

The deployment consists of:
- An isolated Docker network
- MySQL 8.0 container with persistent storage
- Flask application container with proper database connection
- Port forwarding to access the application

## Resources

- Docker Documentation: https://docs.docker.com/
- Terraform Documentation: https://developer.hashicorp.com/terraform/docs
- Flask Documentation: https://flask.palletsprojects.com/
- MySQL Documentation: https://dev.mysql.com/doc/
