# Creates database 'k6' in local InfluxDB (v1.x) if it doesn't exist.
# Uses the InfluxDB HTTP API on port 8086.
# Run: .\create_influxdb_db.ps1

$influxHost = 'http://localhost:8086'
$dbName = 'k6'

# POST query to create database (no-op if it already exists)
$body = @{ q = "CREATE DATABASE \"$dbName\"" }
try {
    Write-Host "Creating database '$dbName' on $influxHost ..."
    $resp = Invoke-RestMethod -Method Post -Uri "$influxHost/query" -Body $body -ErrorAction Stop
    Write-Host "Response:`n" ($resp | ConvertTo-Json -Depth 5)
    Write-Host "Done. Database '$dbName' should exist."
} catch {
    Write-Error "Failed creating database: $_"
}
