# PowerShell script to deploy Flask app using Docker Compose

# Update the db_config.py to use the container name as host
$dbConfigPath = "D:\Linux\FlaskApp\config\db_config.py"
$dbConfig = @"
DB_CONFIG = {
    'host': 'mysql_db',  # Docker container name
    'user': 'admin',
    'password': 'password',
    'database': 'mylistdb'
}
"@
Set-Content -Path $dbConfigPath -Value $dbConfig

# Start the Docker Compose services
Write-Host "Starting services using Docker Compose..." -ForegroundColor Green
docker-compose up -d

# Check if containers are running
Write-Host "`nChecking container status:" -ForegroundColor Green
docker-compose ps

Write-Host "`nDeployment complete!" -ForegroundColor Green
Write-Host "Access your Flask application at: http://localhost:5000" -ForegroundColor Cyan
Write-Host "`nTo clean up, run: docker-compose down" -ForegroundColor Yellow
