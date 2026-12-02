# Common Network Issues

## No internet but local network works
- Check DNS settings
- Try ping 8.8.8.8 vs ping google.com
- Flush DNS: `ipconfig /flushdns` or Clear-DnsClientCache

## Intermittent Wi-Fi
- Check signal strength
- Forget and rejoin network
- Update adapter driver
- Look for channel interference

## Can't reach specific site
- Test with different DNS
- Check proxy settings
- Try different browser / incognito
- Check hosts file

## Printer offline on network
- Ping the printer IP
- Check if printer has correct gateway
- Restart print spooler
- Re-add printer with IP instead of name

## VPN connected but no resources
- Check split tunneling settings
- Verify routes after connect
- Confirm DNS is pointing to internal servers
