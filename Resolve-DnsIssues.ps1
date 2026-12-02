Write-Host "Flushing DNS cache..." -ForegroundColor Cyan
Clear-DnsClientCache

Write-Host "Registering DNS..." -ForegroundColor Cyan
Register-DnsClient

Write-Host "Testing common DNS servers..." -ForegroundColor Cyan
$servers = @("8.8.8.8", "1.1.1.1", "208.67.222.222")
foreach ($s in $servers) {
    $result = Test-Connection -ComputerName $s -Count 2 -Quiet -ErrorAction SilentlyContinue
    $status = if ($result) { "OK" } else { "FAIL" }
    Write-Host "$s : $status"
}

Write-Host "`nCurrent DNS servers:" -ForegroundColor Cyan
Get-DnsClientServerAddress -AddressFamily IPv4 | Where-Object ServerAddresses | Format-Table InterfaceAlias, ServerAddresses -AutoSize
