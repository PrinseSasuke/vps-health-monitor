# VPS Health Monitor

Simple VPS monitoring project using Bash and systemd.

## Features

- RAM monitoring
- Disk usage monitoring
- Load average monitoring
- Logging
- systemd timer automation

## Installation

```bash
cp vps-healthcheck.sh /usr/local/bin/
chmod +x /usr/local/bin/vps-healthcheck.sh

cp vps-health.service /etc/systemd/system/
cp vps-health.timer /etc/systemd/system/

systemctl daemon-reload
systemctl enable --now vps-health.timer

Logs
cat /var/log/vps-health.log
