$adapters = Get-NetAdapter | Where-Object Status -eq 'Up'

foreach ($adapter in $adapters) {
    $ip = Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue
    $dns = Get-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue
    $gateway = (Get-NetRoute -InterfaceIndex $adapter.ifIndex -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue).NextHop

    [PSCustomObject]@{
        Adapter     = $adapter.Name
        Status      = $adapter.Status
        MAC         = $adapter.MacAddress
        Speed       = $adapter.LinkSpeed
        IPv4        = $ip.IPAddress
        Prefix      = $ip.PrefixLength
        Gateway     = $gateway
        DNS         = ($dns.ServerAddresses -join ", ")
    }
}
