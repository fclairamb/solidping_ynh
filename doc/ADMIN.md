### Data

The SQLite database, uploaded files and `config.env` are in `__DATA_DIR__`. They are included in YunoHost backups.

### Configuration

Settings are environment variables (see the [configuration reference](https://solidping.io/docs/configuration)). Add them to `__DATA_DIR__/config.env`, one `SP_NAME=value` per line, then restart the service:

```bash
sudo systemctl restart __APP__
```

The variables written by the package (listen address, public URL, database location) are in the systemd unit and are reset on upgrade; `config.env` is kept.

### First password

`config.env` holds the first admin password you chose at install time. It is only read while that password has not been changed. If you lost it before your first login, edit `SP_ADMIN_PASSWORD` there and restart the service.

### ICMP checks

The service runs with the `CAP_NET_RAW` capability, so ping and traceroute checks work without extra setup.

### Browser checks

Checks that drive a real browser need a Chrome instance reachable over CDP (`SP_CHECKERS_BROWSER_CDP_URL`). The package does not install one.
