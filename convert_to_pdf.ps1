# PowerShell script to convert Markdown to PDF

# Check if pandoc is installed, if not provide instructions
$pandoc_exists = Get-Command pandoc -ErrorAction SilentlyContinue
if (-not $pandoc_exists) {
    Write-Host "Pandoc is not installed. Please install it to convert markdown to PDF:" -ForegroundColor Yellow
    Write-Host "1. Install via chocolatey: choco install pandoc" -ForegroundColor Cyan
    Write-Host "2. Or download from: https://pandoc.org/installing.html" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "After installing Pandoc, run this script again." -ForegroundColor Yellow
    exit
}

# Set file paths
$markdown_file = Join-Path $PSScriptRoot "Introduction_to_Iac.md"
$pdf_file = Join-Path $PSScriptRoot "Introduction_to_Iac.pdf"

# Convert markdown to PDF
Write-Host "Converting Markdown to PDF..." -ForegroundColor Green
pandoc -f markdown -t pdf $markdown_file -o $pdf_file

# Check if conversion was successful
if (Test-Path $pdf_file) {
    Write-Host "PDF successfully created: $pdf_file" -ForegroundColor Green
    Write-Host "You can now submit this file to https://school.wso2.com/" -ForegroundColor Cyan
} else {
    Write-Host "Failed to create PDF. Please check if Pandoc is correctly installed." -ForegroundColor Red
}
