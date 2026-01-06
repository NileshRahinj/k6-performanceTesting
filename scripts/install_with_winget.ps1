<#
Attempt to install Grafana OSS and InfluxDB OSS via winget.
This script uses --silent so it will try to perform unattended installs, but elevation may still be required.
If winget is not available, use the manual instructions in README.md.

Run as Administrator for best results:
  Right-click PowerShell -> Run as Administrator
  .\install_with_winget.ps1
#>

# Ensure running as admin
function Test-IsAdmin { (New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator) }
if (-not (Test-IsAdmin)) {
    Write-Warning "This script is not running as Administrator. Some installs may fail. Re-run as Administrator for best results."
}

$errors = @()

Write-Host "Installing Grafana OSS..."
try {
    winget install --id GrafanaLabs.Grafana.OSS --exact --accept-source-agreements --accept-package-agreements --silent -e
    Write-Host "Grafana install command finished."
} catch {
    $errors += "Grafana: $_"
}

Write-Host "Installing InfluxDB OSS..."
try {
    winget install --id InfluxData.InfluxDB.OSS --exact --accept-source-agreements --accept-package-agreements --silent -e
    Write-Host "InfluxDB install command finished."
} catch {
    $errors += "InfluxDB: $_"
}

if ($errors.Count -gt 0) {
    Write-Error "Some installs reported errors:`n$($errors -join "`n")"
} else {
    Write-Host "Install commands completed. Check the service status or start the apps (Grafana may require a Windows service start)."
}
