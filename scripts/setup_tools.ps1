Write-Host "Checking and installing required tools for DevSecOps Pipeline..." -ForegroundColor Cyan

function Install-Tool {
    param (
        [string]$Name,
        [string]$Command,
        [string]$WingetId
    )

    if (Get-Command $Command -ErrorAction SilentlyContinue) {
        Write-Host "$Name is already installed." -ForegroundColor Green
    } else {
        Write-Host "$Name not found. Attempting installation via Winget..." -ForegroundColor Yellow
        winget install --id $WingetId -e --source winget
        if ($LASTEXITCODE -eq 0) {
            Write-Host "$Name installed successfully." -ForegroundColor Green
        } else {
            Write-Host "Failed to install $Name via Winget. Please install manually." -ForegroundColor Red
        }
    }
}

# Check for Docker (Manual install usually required for Desktop)
if (Get-Command "docker" -ErrorAction SilentlyContinue) {
    Write-Host "Docker is installed." -ForegroundColor Green
} else {
    Write-Host "Docker is NOT installed. Please install Docker Desktop manually from https://www.docker.com/products/docker-desktop/" -ForegroundColor Red
}

Install-Tool -Name "Kind" -Command "kind" -WingetId "Kubernetes.kind"
Install-Tool -Name "Terraform" -Command "terraform" -WingetId "HashiCorp.Terraform"
Install-Tool -Name "Helm" -Command "helm" -WingetId "Helm.Helm"
Install-Tool -Name "Kubectl" -Command "kubectl" -WingetId "Kubernetes.kubectl"

Write-Host "Tool check complete. You may need to restart your terminal/system for PATH changes to take effect." -ForegroundColor Cyan
