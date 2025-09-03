# PowerShell script for deploying the Flask app with Terraform

# Navigate to the terraform directory
Set-Location -Path $PSScriptRoot

# Initialize Terraform
Write-Host "Initializing Terraform..." -ForegroundColor Green
terraform init

# Apply the Terraform configuration
Write-Host "Applying Terraform configuration..." -ForegroundColor Green
terraform apply -auto-approve

# Get the Flask app URL
$flask_app_url = terraform output -raw flask_app_url

Write-Host "`nDeployment complete!" -ForegroundColor Green
Write-Host "Access your Flask application at: $flask_app_url" -ForegroundColor Cyan
Write-Host "`nTo destroy the resources, run: terraform destroy -auto-approve" -ForegroundColor Yellow
