# Flask App with Docker and Terraform

This repository contains a Python Flask application with MySQL database, deployed using Docker and Terraform Infrastructure as Code (IaC).

## Project Structure

```
.
├── app.py                 # Main Flask application
├── Dockerfile             # Docker container definition for Flask app
├── requirements.txt       # Python dependencies
├── config/
│   └── db_config.py       # Database connection configuration
├── templates/
│   ├── add.html           # HTML template for adding items
│   └── show.html          # HTML template for showing items
├── docker-compose.yml     # Docker Compose configuration
├── terraform/             # Terraform infrastructure as code
│   ├── main.tf            # Main Terraform configuration
│   ├── variables.tf       # Variable definitions
│   ├── terraform.tfvars   # Variable values
│   └── modules/           # Terraform modules
│       ├── network/       # Network module
│       ├── mysql/         # MySQL database module
│       └── flask_app/     # Flask app module
└── DEPLOYMENT_GUIDE.md    # Deployment instructions
```

## About this Project

This project demonstrates Infrastructure as Code (IaC) principles using Terraform to deploy a containerized Flask application with MySQL database. The application is a simple list manager that allows adding, viewing, and deleting items, with data stored in MySQL.

## Deployment Options

The application can be deployed using:

1. **Docker Compose** (recommended for simplicity)
2. **Terraform** (recommended for learning IaC principles)

For detailed deployment instructions, see the [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) file.

## Assignment Details

This project was created as part of the WSO2 Introduction to Infrastructure as Code assignment. The goal was to demonstrate the ability to:

- Use proper resource documentation for infrastructure setup
- Write clean and understandable IaC using Terraform
- Apply modularization and code reuse principles
- Create maintainable code for common extensions or changes

## License

MIT
