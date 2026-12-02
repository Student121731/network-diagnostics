param(
    [string]$Target = "8.8.8.8",
    [string]$Hostname = "google.com",
    [int]$Count = 4
)

Write-Host "=== Ping Test ===" -ForegroundColor Cyan
Test-Connection -ComputerName $Target -Count $Count -ErrorAction SilentlyContinue | Format-Table -AutoSize

Write-Host "`n=== DNS Resolution ===" -ForegroundColor Cyan
try {
    $result = Resolve-DnsName -Name $Hostname -ErrorAction Stop
    $result | Select-Object Name, Type, IPAddress | Format-Table -AutoSize
} catch {
    Write-Host "DNS resolution failed: $_" -ForegroundColor Red
}

Write-Host "`n=== HTTP Reachability ===" -ForegroundColor Cyan
try {
    $response = Invoke-WebRequest -Uri "https://$Hostname" -Method Head -TimeoutSec 5 -UseBasicParsing -ErrorAction Stop
    Write-Host "HTTPS to $Hostname : $($response.StatusCode) $($response.StatusDescription)" -ForegroundColor Green
} catch {
    Write-Host "HTTPS check failed: $_" -ForegroundColor Red
}

Write-Host "`n=== Default Gateway ===" -ForegroundColor Cyan
$gateway = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue | Select-Object -First 1).NextHop
if ($gateway) {
    Test-Connection -ComputerName $gateway -Count 2 -ErrorAction SilentlyContinue | Format-Table -AutoSize
} else {
    Write-Host "No default gateway found" -ForegroundColor Yellow
}
