
# ==========================================
# CyberOps Decentralized Policy Framework
# Member 3 - Question 3
# ==========================================

Write-Host "Starting CyberOps Policy Engine..." -ForegroundColor Cyan

# 1. CORPORATE WALLPAPER

$Folder = "$env:ProgramData\CyberOps"
$WallpaperPath = "$Folder\images.jpeg"

New-Item -ItemType Directory -Path $Folder -Force | Out-Null

$WallpaperURL = "https://raw.githubusercontent.com/Wania-Nasir/CyberOps-Policy-Framework/main/images.jpeg"

try {
    Invoke-WebRequest -Uri $WallpaperURL -OutFile $WallpaperPath -ErrorAction Stop

    Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" `
        -Name Wallpaper -Value $WallpaperPath

    Add-Type @"
using System;
using System.Runtime.InteropServices;

public class Wallpaper {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(
        int action, int param, string path, int flags
    );
}
"@

    [Wallpaper]::SystemParametersInfo(20, 0, $WallpaperPath, 3) | Out-Null

    Write-Host "Wallpaper applied successfully." -ForegroundColor Green
}
catch {
    Write-Host "Wallpaper download failed. Check GitHub image URL." -ForegroundColor Red
    Write-Host $_.Exception.Message
}

# 2. CREATE LOCAL USER ACCOUNT

$UserName = "LabAdmin"

if (-not (Get-LocalUser -Name $UserName -ErrorAction SilentlyContinue)) {

    $Password = Read-Host "Enter password for LabAdmin" -AsSecureString

    New-LocalUser -Name $UserName `
        -Password $Password `
        -FullName "CyberOps Lab Administrator" `
        -Description "Created by CyberOps Policy Engine"

    Write-Host "LabAdmin account created." -ForegroundColor Green
}
else {
    Write-Host "LabAdmin already exists." -ForegroundColor Yellow
}

# Assign LabAdmin to local Users group

$GroupMembers = Get-LocalGroupMember -Group "Users"

if (-not ($GroupMembers | Where-Object { $_.Name -like "*\LabAdmin" })) {
    Add-LocalGroupMember -Group "Users" -Member $UserName
}

Write-Host "Local group assignment completed." -ForegroundColor Green

# 3. ENFORCE LOCAL ACCOUNT POLICIES

net accounts /minpwlen:10
net accounts /maxpwage:90
net accounts /minpwage:1
net accounts /uniquepw:5

Write-Host "Local account policies applied." -ForegroundColor Green

# 4. DISPLAY VERIFICATION

Write-Host "`nChecking LabAdmin account:"
Get-LocalUser -Name LabAdmin

Write-Host "`nCurrent account policies:"
net accounts

Write-Host "`nCyberOps Policy Engine completed." -ForegroundColor Cyan
