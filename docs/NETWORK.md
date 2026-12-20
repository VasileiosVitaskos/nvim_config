# The network toolkit, 90s style

```text
 ┌─────────────────────────────────────────────────────────────┐
 │  C:\> the classic command-line tools for looking at a       │
 │  network: who am I, who is out there, what talks to what.   │
 └─────────────────────────────────────────────────────────────┘
```

Rule of the old days that still holds: scan, sniff and test only machines and networks that are
yours, or where you have written permission. Scanning someone else's network is illegal in most
countries, Greece and Canada included.

Install what is missing (Ubuntu / Pop!_OS):

```bash
sudo apt install iputils-ping traceroute mtr-tiny dnsutils whois curl wget netcat-openbsd \
  nmap tcpdump iperf3 telnet lftp net-tools iproute2 openssl
```

## 1. Who am I

| Command | What |
| :- | :- |
| `hostname -I` | my IP addresses on the local network |
| `ip -br addr` | every interface, short form |
| `ip route` | default gateway (`default via ...`) |
| `curl ifconfig.me` | my public IP, as the internet sees it |
| `cat /etc/resolv.conf` | which DNS server I ask |
| `nmcli dev wifi` | nearby Wi-Fi networks and signal (Pop!_OS) |

## 2. Is it alive, and how far

| Command | What |
| :- | :- |
| `ping -c 4 1.1.1.1` | 4 packets, then stop; tests the internet without DNS |
| `ping -c 4 github.com` | tests DNS and the internet together |
| `traceroute github.com` | every router on the way |
| `mtr github.com` | traceroute that keeps running: loss and delay per hop |
| `tracepath github.com` | traceroute without root |

If `ping 1.1.1.1` works but `ping github.com` does not, the problem is DNS.

## 3. Names (DNS)

| Command | What |
| :- | :- |
| `dig github.com` | full DNS answer |
| `dig +short github.com` | only the addresses |
| `dig MX gmail.com +short` | mail servers |
| `dig @8.8.8.8 example.com` | ask a specific DNS server |
| `dig -x 140.82.121.4` | reverse: IP to name |
| `host github.com` | short and simple |
| `nslookup github.com` | the old one, also on Windows |
| `whois example.com` | who owns a domain, when it expires |

## 4. The web from the terminal

| Command | What |
| :- | :- |
| `curl https://example.com` | print the page |
| `curl -I https://example.com` | headers only (status, server, caching) |
| `curl -v https://example.com` | everything: TLS handshake, request, response headers |
| `curl -L http://example.com` | follow redirects |
| `curl -o out.html URL` / `curl -O URL` | save to a file / keep the remote name |
| `curl -s URL \| python3 -m json.tool` | pretty-print a JSON API |
| `curl -X POST -H 'Content-Type: application/json' -d '{"a":1}' URL` | send JSON |
| `curl -w '%{http_code} %{time_total}s\n' -o /dev/null -s URL` | status code and time only |
| `wget URL` | download a file |
| `wget -c URL` | resume a broken download |
| `wget -r -np -l 2 -w 1 URL` | mirror 2 levels deep, 1 s pause per file (be polite) |
| `curl wttr.in/Thessaloniki` | the weather, in ASCII |
| `curl cheat.sh/tar` | a cheatsheet for any command |

## 5. Ports and connections

| Command | What |
| :- | :- |
| `ss -tulpn` | what listens on this machine (TCP, UDP, with process) |
| `ss -tp` | open connections now |
| `sudo lsof -i :8080` | which process holds port 8080 |
| `nc -zv host 22` | is port 22 open on host |
| `nc -zv host 20-25` | a range of ports |
| `telnet host 25` | talk to a service by hand |

Talk HTTP by hand, like in 1995:

```bash
printf 'GET / HTTP/1.1\r\nHost: example.com\r\nConnection: close\r\n\r\n' | nc example.com 80
```

## 6. Netcat, the swiss army knife

| Command | What |
| :- | :- |
| `nc -l 9000` then `nc host 9000` | a two-way chat between two machines |
| `nc -l 9000 > file` then `nc host 9000 < file` | send a file with no SSH, no setup |
| `tar cz dir \| nc host 9000` and `nc -l 9000 \| tar xz` | send a whole folder |
| `python3 -m http.server 8000` | share the current folder on your LAN; open `http://<your-ip>:8000` |

Netcat sends plain text, without encryption: fine on your own LAN, not over the internet.

## 7. Scanning (only your own network)

| Command | What |
| :- | :- |
| `nmap -sn 192.168.1.0/24` | which devices are up on the home network |
| `nmap localhost` | open ports on this machine |
| `nmap -sV -p 22,80,443 192.168.1.10` | which software answers on these ports |
| `nmap -A 192.168.1.10` | OS guess, versions, scripts (slow and loud) |
| `ip neigh` | devices this machine has talked to (the ARP table) |

## 8. Watching packets

| Command | What |
| :- | :- |
| `sudo tcpdump -i any port 53` | every DNS question leaving the machine |
| `sudo tcpdump -i any host 1.1.1.1` | traffic to and from one host |
| `sudo tcpdump -i any -A port 80` | plain HTTP, printed as text |
| `sudo tcpdump -i any -w cap.pcap` | save, then open in Wireshark |

## 9. TLS and certificates

| Command | What |
| :- | :- |
| `openssl s_client -connect github.com:443 -servername github.com </dev/null` | the TLS handshake and the chain |
| `... \| openssl x509 -noout -dates -subject -issuer` | when the certificate expires, who issued it |
| `openssl rand -hex 32` | a random secret |
| `sha256sum file` | fingerprint of a file |

## 10. Speed

| Command | What |
| :- | :- |
| `iperf3 -s` on one machine, `iperf3 -c <ip>` on the other | real throughput between two machines |
| `curl -o /dev/null -w '%{speed_download}\n' URL` | download speed in bytes per second |
| `ping -c 100 -i 0.2 host \| tail -2` | packet loss and jitter |

## 11. Old protocols, for the museum

| Command | What |
| :- | :- |
| `lftp ftp.example.com` | FTP client (`ls`, `get`, `mirror`) |
| `telnet towel.blinkenlights.nl` | Star Wars in ASCII, if it is still up |
| `finger user@host` | who is logged in, the 1980s way |
| `talk user` | chat with someone on the same machine |

## 12. Firewall (look, do not touch on servers you do not own)

| Command | What |
| :- | :- |
| `sudo ufw status verbose` | Ubuntu / Pop!_OS firewall rules |
| `sudo nft list ruleset` | the rules underneath |
| `sudo iptables -L -n -v` | the older view |
