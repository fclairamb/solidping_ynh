<h1>
  <img src="https://raw.githubusercontent.com/fclairamb/solidping/main/res/logo_256.png" width="32px" alt="Logo of SolidPing">
  SolidPing, packaged for YunoHost
</h1>

Uptime monitoring with alerting, incidents and public status pages

[![Official app website](https://img.shields.io/badge/Official_app_website-darkgreen?style=for-the-badge)](https://www.solidping.io)
[![App Demo](https://img.shields.io/badge/App_Demo-blue?style=for-the-badge)](https://solidping.io/demo)
[![Version: 0.69.2~ynh1](https://img.shields.io/badge/Version-0.69.2~ynh1-rgb(18,138,11)?style=for-the-badge)](https://github.com/fclairamb/solidping_ynh)

## Overview

SolidPing watches your websites, servers and services and tells you when something goes down.

- More than 40 check types: HTTP, TCP, ping, DNS, TLS certificates, SMTP, databases, heartbeats and more
- Alerts by email, Slack, Discord, Telegram, webhooks and other channels
- Incidents and on-call escalation
- Public status pages, under `/s`
- Private agents that run checks from inside another network

**Shipped version:** 0.69.2~ynh1

SolidPing needs a domain or subdomain of its own, and uses its own accounts (no YunoHost SSO).

## Screenshots

![Screenshot of SolidPing](./doc/screenshots/dashboard.png)

## Install

```bash
sudo yunohost app install https://github.com/fclairamb/solidping_ynh
```

## Developer info

Upstream SolidPing repository: <https://github.com/fclairamb/solidping>

The `testing` branch can be tested using:

```bash
# fresh install:
sudo yunohost app install https://github.com/fclairamb/solidping_ynh/tree/testing

# upgrade an existing install:
sudo yunohost app upgrade solidping -u https://github.com/fclairamb/solidping_ynh/tree/testing
```

Packaging documentation: <https://doc.yunohost.org/packaging_apps>
