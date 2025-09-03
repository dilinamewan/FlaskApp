# Flask App Deployment with Docker and Terraform

This project demonstrates Infrastructure as Code (IaC) by using Terraform to deploy a Python Flask application and MySQL database using Docker containers.

## Project Structure

```
terraform/
├── main.tf                 # Main Terraform configuration
├── variables.tf            # Global variable declarations
├── terraform.tfvars        # Variable values
├── modules/
    ├── network/            # Docker network module
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    ├── mysql/              # MySQL database module
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── flask_app/          # Flask application module
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Prerequisites

- Terraform >= 1.0.0
- Docker (Rancher Desktop or Docker Desktop)

## Configuration

You can customize the deployment by modifying the `terraform.tfvars` file:

```hcl
mysql_root_password = "rootpassword"
mysql_database      = "mylistdb"
mysql_user          = "admin"
mysql_password      = "password"
app_port            = 5000
```

## Deployment Steps

1. Initialize Terraform:

```bash
cd terraform
terraform init
```

2. Preview the changes:

```bash
terraform plan
```

3. Apply the configuration:

```bash
terraform apply
```

4. After successful deployment, access the Flask app at: http://localhost:5000

## Cleanup

To destroy all resources:

```bash
terraform destroy
```

## Architecture

The deployment consists of:
- An isolated Docker network for secure communication
- A MySQL 8.0 container with persistent volume storage
- A Flask application container connected to the MySQL database

## Features

- Modular design for reusability and maintainability
- Persistent MySQL data using Docker volumes
- Environment variable configuration for both containers
- Health checks for MySQL
- Custom database configuration for the Flask app
