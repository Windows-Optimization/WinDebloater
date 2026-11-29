<#
.SYNOPSIS
    Windows 11 Custom Optimizer & Debloater Script
.DESCRIPTION
    Removes standard consumer bloatware apps, disables telemetry services,
    and applies performance-oriented registry tweaks for Windows 11.
#>

# Ensure the script is running with Administrator privileges
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Please run this script as an Administrator!"
    Exit
}

Write-Host "=== Starting Windows 11 Optimization & Debloat == " -ForegroundColor Cyan

# ------------------------------------------------------------------
# SECTION 1: Remove Bloatware Apps (AppX Packages)
# ------------------------------------------------------------------
Write-Host "`n[+] Removing pre-installed bloatware apps..." -ForegroundColor Yellow

# Array of app package name patterns to strip out
$BloatApps = @(
    "*Microsoft.3DBuilder*",
    "*Microsoft.BingNews*",
    "*Microsoft.BingWeather*",
    "*Microsoft.GetHelp*",
    "*Microsoft.Getstarted*",
    "*Microsoft.MicrosoftOfficeHub*",
    "*Microsoft.MicrosoftSolitaireCollection*",
    "*Microsoft.People*",
    "*Microsoft.PowerAutomateDesktop*",
    "*Microsoft.SkypeApp*",
    "*Microsoft.Todos*",
    "*Microsoft.WindowsAlarms*",
    "*Microsoft.WindowsCamera*",
    "*microsoft.windowscommunicationsapps*", # Mail & Calendar
    "*Microsoft.WindowsFeedbackHub*",
    "*Microsoft.WindowsMaps*",
    "*Microsoft.WindowsSoundRecorder*",
    "*Microsoft.Xbox.TCUI*",
    "*Microsoft.XboxApp*",
    "*Microsoft.XboxGameOverlay*",
    "*Microsoft.XboxGamingOverlay*",
    "*Microsoft.XboxIdentityProvider*",
    "*Microsoft.XboxSpeechToTextOverlay*",
    "*Microsoft.YourPhone*",
    "*Microsoft.ZuneMusic*",
    "*Microsoft.ZuneVideo*",
    # Third-party preinstalls that sometimes slip in
    "*Disney*",
    "*SpotifyAB.SpotifyMusic*",
    "*TikTok*",
    "*King.CandyCrushSaga*"
)

foreach ($app in $BloatApps) {
    # Remove for current user
    Get-AppxPackage -Name $app -AllUsers -ErrorAction SilentlyContinue | Remove-AppxPackage -ErrorAction SilentlyContinue
    # Remove provisioned package so it doesn't reinstall for new users
    Get-AppxProvisionedPackage -Online | Where-Object {$_.PackageName -like $app} | Remove-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue
}
Write-Host "[+] Bloatware apps removal complete." -ForegroundColor Green


# ------------------------------------------------------------------
# SECTION 2: Disable Telemetry & Data Collection Services
# ------------------------------------------------------------------
Write-Host "`n[+] Disabling Telemetry and Tracking services..." -ForegroundColor Yellow

$ServicesToDisable = @(
    "DiagTrack",          # Diagnostics Tracking Service
    "dmwappushservice",   # WAP Push Message Routing Service
    "RetailDemo"          # Retail Demo Service
)

foreach ($svc in $ServicesToDisable) {
    if (Get-Service -Name $svc -ErrorAction SilentlyContinue) {
        Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
        Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
        Write-Host "    - Disabled service: $svc"
    }
}


# ------------------------------------------------------------------
# SECTION 3: Windows 11 UI & Registry Tweaks
# ------------------------------------------------------------------
Write-Host "`n[+] Applying Windows 11 UI and Privacy Registry Tweaks..." -ForegroundColor Yellow

# 1. Disable Bing Search in Start Menu
Set-ItemProperty -Path "HKCU:\Software\Policies\Microsoft\Windows\Explorer" -Name "DisableSearchBoxSuggestions" -Value 1 -Force -ErrorAction SilentlyContinue

# 2. Disable Copilot button / AI integration (if present)
$CopilotPath = "HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot"
if (!(Test-Path $CopilotPath)) { New-Item -Path $CopilotPath -Force | Out-Null }
Set-ItemProperty -Path $CopilotPath -Name "TurnOffWindowsCopilot" -Value 1 -Force

# 3. Disable Widgets feature on taskbar
$ExplorerAdvanced = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
Set-ItemProperty -Path $ExplorerAdvanced -Name "TaskbarDa" -Value 0 -Force -ErrorAction SilentlyContinue

# 4. Show file extensions by default in File Explorer
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -Value 0 -Force

Write-Host "[+] Registry adjustments completed." -ForegroundColor Green


# ------------------------------------------------------------------
# SECTION 4: Final Cleanup
# ------------------------------------------------------------------
Write-Host "`n[+] Running garbage collection / clearing temp files..." -ForegroundColor Yellow
Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host " Optimization & Debloating Complete! Restart your PC." -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan
