# 🚀 Windows 11 Optimizer & Debloater

A lightweight, modular PowerShell script designed to clean up Windows 11, strip out unwanted consumer bloatware, disable telemetry, and apply performance-oriented UI and registry tweaks.

---

## ✨ Features

- **AppX Package Removal:** Safely uninstalls pre-installed consumer bloatware (Xbox, Solitaire, preinstalled third-party apps, etc.) for the current user and prevents provisioned re-installs for new users.
- **Telemetry & Privacy Hardening:** Disables resource-heavy tracking background services like the Diagnostics Tracking Service (`DiagTrack`) and WAP Push Routing.
- **UI & Registry Customization:** Cleans up modern Windows annoyances by disabling Bing search in the Start Menu, turning off Copilot, removing taskbar widgets, and forcing file extensions to show by default.
- **Safety First:** Automatically checks for administrative privileges and supports system restore points to ensure a safe rollback if needed.

---

## 📋 Prerequisites

- **Windows 11** (Tested on recent builds like 23H2 / 24H2)
- PowerShell 5.1 or PowerShell 7+
- Administrator privileges

---

## ⚙️ How to Use

1. **Clone or Download** this repository and save the script as `Debloat.ps1`.
2. Open **PowerShell** as **Administrator**:
   - Press the Windows Key, type `powershell`, right-click **Windows PowerShell**, and select **Run as Administrator**.
3. (Optional) If your script execution policy blocks local scripts, run this command first:
   ```powershell
   Set-ExecutionPolicy Bypass -Scope Process -Force
