<#
Downloads Grafana dashboard JSON from grafana.com for ID 2587 and imports it into a local Grafana instance.
Usage:
  .\import_grafana_dashboard.ps1 -GrafanaUrl http://localhost:3000 -ApiKey "<api_key>"  # prefers API key
  or
  .\import_grafana_dashboard.ps1 -GrafanaUrl http://localhost:3000 -User admin -Password admin

Notes:
- If you provide an API key, it must have `dashboards:write` permission. Using admin user/password is simpler for local setups.
- Dashboard 2587 will be downloaded from grafana.com and then posted to Grafana's import API.
#>

param(
    [string]$GrafanaUrl = 'http://localhost:3000',
    [string]$ApiKey = '',
    [string]$User = 'admin',
    [string]$Password = 'admin'
)

# Fetch dashboard JSON from grafana.com
$dashId = 2587
$downloadUrl = "https://grafana.com/api/dashboards/$dashId/revisions/latest/download"
Write-Host "Downloading dashboard $dashId from $downloadUrl ..."
try {
    $dashJson = Invoke-RestMethod -Uri $downloadUrl -UseBasicParsing -ErrorAction Stop
} catch {
    Write-Error "Failed to download dashboard JSON: $_"
    exit 1
}

# Build import payload
$payload = @{ dashboard = $dashJson; overwrite = $true } | ConvertTo-Json -Depth 50

# Prepare headers
$headers = @{ 'Content-Type' = 'application/json' }
if ($ApiKey -ne '') {
    $headers['Authorization'] = "Bearer $ApiKey"
} else {
    $creds = New-Object System.Management.Automation.PSCredential($User,(ConvertTo-SecureString $Password -AsPlainText -Force))
}

$importUrl = "$GrafanaUrl/api/dashboards/import"
Write-Host "Importing dashboard into Grafana at $importUrl ..."
try {
    if ($ApiKey -ne '') {
        $resp = Invoke-RestMethod -Method Post -Uri $importUrl -Body $payload -Headers $headers -ErrorAction Stop
    } else {
        $resp = Invoke-RestMethod -Method Post -Uri $importUrl -Body $payload -Headers $headers -Credential $creds -ErrorAction Stop
    }
    Write-Host "Import response:`n" ($resp | ConvertTo-Json -Depth 5)
} catch {
    Write-Error "Failed to import dashboard: $_"
    exit 1
}

Write-Host "Dashboard import complete. Open Grafana at $GrafanaUrl and view Dashboards -> Manage."