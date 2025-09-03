# PowerShell script to deploy Flask app and MySQL using Docker commands

# Create a Docker network
Write-Host "Creating Docker network..." -ForegroundColor Green
docker network create flask_mysql_network

# Run MySQL container
Write-Host "Starting MySQL container..." -ForegroundColor Green
docker run -d `
    --name mysql_db `
    --network flask_mysql_network `
    -e MYSQL_ROOT_PASSWORD=rootpassword `
    -e MYSQL_DATABASE=mylistdb `
    -e MYSQL_USER=admin `
    -e MYSQL_PASSWORD=password `
    -v mysql_data_volume:/var/lib/mysql `
    mysql:8.0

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

# Build Flask app image
Write-Host "Building Flask app image..." -ForegroundColor Green
docker build -t flask-app-image D:\Linux\FlaskApp

# Run Flask app container
Write-Host "Starting Flask app container..." -ForegroundColor Green
docker run -d `
    --name flask_app `
    --network flask_mysql_network `
    -p 5000:5000 `
    -v "${dbConfigPath}:/app/config/db_config.py" `
    flask-app-image

# Check if containers are running
Write-Host "`nChecking container status:" -ForegroundColor Green
docker ps

Write-Host "`nDeployment complete!" -ForegroundColor Green
Write-Host "Access your Flask application at: http://localhost:5000" -ForegroundColor Cyan
Write-Host "`nTo clean up, run: docker-compose down" -ForegroundColor Yellow
