# PowerShell script to initialize Git and push to GitHub

# Define the GitHub repository details
$repoName = "flask-app-terraform-docker"
$repoDescription = "Python Flask application with MySQL database, deployed using Docker and Terraform Infrastructure as Code (IaC)"

# Check if Git is installed
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Error: Git is not installed. Please install Git first." -ForegroundColor Red
    Exit 1
}

# Initialize Git repository
Write-Host "Initializing Git repository..." -ForegroundColor Green
git init

# Add all files to staging
Write-Host "Adding files to Git..." -ForegroundColor Green
git add .

# Initial commit
Write-Host "Creating initial commit..." -ForegroundColor Green
git commit -m "Initial commit: Flask App with Docker and Terraform"

# Create GitHub repository using GitHub CLI if installed
$ghInstalled = Get-Command gh -ErrorAction SilentlyContinue
if ($ghInstalled) {
    Write-Host "Creating GitHub repository using GitHub CLI..." -ForegroundColor Green
    Write-Host "Please authenticate with GitHub if prompted." -ForegroundColor Yellow
    
    gh auth status -h github.com
    if ($LASTEXITCODE -ne 0) {
        gh auth login
    }
    
    gh repo create $repoName --public --description $repoDescription --source=. --push
    
    Write-Host "`nRepository created and code pushed successfully!" -ForegroundColor Green
    Write-Host "Your repository is available at: https://github.com/$(gh api user --jq '.login')/$repoName" -ForegroundColor Cyan
}
else {
    # GitHub CLI not installed, provide manual instructions
    Write-Host "`nGitHub CLI not detected. To push to GitHub, please:" -ForegroundColor Yellow
    Write-Host "1. Create a new repository on GitHub: https://github.com/new" -ForegroundColor Yellow
    Write-Host "2. Name your repository: $repoName" -ForegroundColor Yellow
    Write-Host "3. Run the following commands after creating the repository:" -ForegroundColor Yellow
    Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/$repoName.git" -ForegroundColor Cyan
    Write-Host "   git branch -M main" -ForegroundColor Cyan
    Write-Host "   git push -u origin main" -ForegroundColor Cyan
    
    # Set main branch
    git branch -M main
}
