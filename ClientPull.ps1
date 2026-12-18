
# ==========================================
# CyberOps Client Policy Pull Script
# Member 3 - Question 3
# ==========================================

Write-Host "Connecting to GitHub Policy Repository..." -ForegroundColor Cyan

$Folder = "$env:ProgramData\CyberOps"
$GitHubURL = "https://raw.githubusercontent.com/Wania-Nasir/CyberOps-Policy-Framework/main/Set-ClientPolicy.ps1"
$LocalPath = "$Folder\Set-ClientPolicy.ps1"

New-Item -ItemType Directory -Path $Folder -Force | Out-Null

try {
    Invoke-WebRequest -Uri $GitHubURL -OutFile $LocalPath -ErrorAction Stop

    Write-Host "Latest policy downloaded successfully." -ForegroundColor Green

    Write-Host "Executing downloaded policy..." -ForegroundColor Cyan

    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $LocalPath

    Write-Host "Client policy execution completed." -ForegroundColor Green
}
catch {
    Write-Host "Policy download or execution failed." -ForegroundColor Red
    Write-Host $_.Exception.Message
}
