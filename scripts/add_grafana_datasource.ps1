<#
(Optional) Adds InfluxDB datasource to Grafana using Grafana HTTP API.
- This uses basic auth by default (admin/admin). If you have a different admin password or an API key, update the variables.
- If you prefer, follow the GUI steps in the README instead.

Usage:
  .\add_grafana_datasource.ps1
#>

$grafanaUrl = 'http://localhost:3000'
$grafanaUser = 'admin'
$grafanaPass = 'admin'  # change if different or use API key

ds = @{
    name = 'k6-influx'
    type = 'influxdb'
    access = 'proxy'
    url = 'http://localhost:8086'
    database = 'k6'
    isDefault = $false
    jsonData = @{ httpMode = 'POST' }
}

$body = @{ "name" = $ds.name; "type" = $ds.type; "url" = $ds.url; "access" = $ds.access; "database" = $ds.database; "jsonData" = $ds.jsonData } | ConvertTo-Json -Depth 5

try {
    Write-Host "Adding Grafana datasource 'k6-influx' to $grafanaUrl ..."
    $resp = Invoke-RestMethod -Method Post -Uri "$grafanaUrl/api/datasources" -Body $body -Headers @{ "Content-Type" = "application/json" } -Credential (New-Object System.Management.Automation.PSCredential($grafanaUser,(ConvertTo-SecureString $grafanaPass -AsPlainText -Force))) -ErrorAction Stop
    Write-Host "Response:`n" ($resp | ConvertTo-Json -Depth 5)
} catch {
    Write-Error "Failed adding datasource: $_"
}
