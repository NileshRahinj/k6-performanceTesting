<#
Runs a k6 script and writes metrics to local InfluxDB database `k6`.
Usage:
  .\run_k6_to_influx.ps1 -Script "scripts/step4-realistic.js" -ExtraArgs "--vus 10 --duration 30s"

This script assumes:
 - k6 is installed and in PATH
 - InfluxDB is available at http://localhost:8086 and database `k6` exists
#>
param(
    [string]$Script = "scripts/step4-realistic.js",
    [string]$InfluxHost = "http://localhost:8086/k6",
    [string]$ExtraArgs = ""
)

# Build k6 command
$k6Cmd = "k6 run --out influxdb=$InfluxHost $ExtraArgs $Script"
Write-Host "Running: $k6Cmd"

try {
    & k6 run --out "influxdb=$InfluxHost" $ExtraArgs $Script
} catch {
    Write-Error "k6 failed: $_"
}
