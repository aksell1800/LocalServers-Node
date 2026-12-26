<div align="center">

<h1>LocalServers Node</h1>

<p><b>Run servers on another phone, a VPS or any Linux machine, and manage them from your main LocalServers panel.</b></p>

<p>
<img src="https://img.shields.io/badge/version-v2.0.2-4f8cff?style=for-the-badge" alt="version">
<img src="https://img.shields.io/badge/Termux-Android%207%2B-10b981?style=for-the-badge" alt="Termux">
<img src="https://img.shields.io/badge/Ubuntu%20%2F%20Debian-VPS-e95420?style=for-the-badge" alt="Ubuntu and Debian">
<img src="https://img.shields.io/badge/dependencies-0-8b5cf6?style=for-the-badge" alt="no dependencies">
</p>

<p>
<a href="https://github.com/aksell1800/LocalServers"><img src="https://img.shields.io/badge/MAIN%20PANEL-LocalServers-4f8cff?style=for-the-badge&logo=github&logoColor=white" alt="Main panel"></a>
</p>

</div>

---

## Install in one command

```bash
curl -fsSL https://raw.githubusercontent.com/aksell1800/LocalServers-Node/main/install.sh | sh
```

Works on **Termux** and **Debian / Ubuntu**. It installs the packages and Node.js, downloads the node, installs the `lsnode` command and starts it. A **connect code** is printed at the end. Run the same command again to update.

## How it works

1. Install and start the node. It prints a **connect code**.
2. In the main panel open **Admin → Node → Add node**, paste the code and set the **RAM** and **Storage** quota of the node (in MiB).
3. When you create a server, pick the node in the **Node** list. Its RAM and disk limits count against that node's quota.

Everything else (console, files, backups, schedules, startup automation, add-ons) works the same, and the data stays on the node.

<details>
<summary><b>Manual install</b></summary>

```bash
git clone https://github.com/aksell1800/LocalServers-Node.git
cd LocalServers-Node
sh install-command.sh
lsnode start
```

Termux needs `pkg install git nodejs python unzip xz-utils tar`. On Ubuntu install Node.js 18.15 or newer, `git`, `curl`, `unzip`, `tar` and `xz-utils`. Minecraft servers need Java on a VPS: `sudo apt install -y openjdk-21-jre-headless`. Steam eggs need `sudo dpkg --add-architecture i386 && sudo apt update && sudo apt install -y lib32gcc-s1 lib32stdc++6`.

</details>

## Commands

| Command | What it does |
|---|---|
| `lsnode start` | Starts the node and prints the connect code |
| `lsnode stop` / `lsnode restart` | Stops or restarts the node and its servers |
| `lsnode status` | Shows the state and the connect code |
| `lsnode token` | Prints the connect code. `lsnode token --new` creates a new secret (the old code stops working) |
| `lsnode address HOST[:PORT]` | Sets the address the panel uses, for example a public IP or a domain. `lsnode address -` goes back to automatic |
| `lsnode update` | Downloads the latest version and restarts |
| `lsnode log` | Shows the latest log lines (`-f` follows them) |

The node listens on port **3100**. Change it with `PORT=4000 lsnode start`.

## Connecting the panel

The main panel must be able to reach the node on its port:

- **Same Wi-Fi or network:** the automatic address (`http://192.168.x.x:3100`) is enough.
- **Different networks:** install [Tailscale](https://tailscale.com) on both devices and use the node's `100.x.x.x` address (`lsnode address 100.x.x.x`), or use a VPS with a public IP and open port 3100 (`lsnode address 203.0.113.5`).

After changing the address, run `lsnode restart` and use the new connect code.

## Run as a service on a VPS (systemd)

```ini
# /etc/systemd/system/localservers-node.service
[Unit]
Description=LocalServers Node
After=network-online.target

[Service]
WorkingDirectory=/home/YOURUSER/LocalServers-Node
ExecStart=/usr/bin/node daemon.js
Restart=always
User=YOURUSER

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl enable --now localservers-node
cat ~/LocalServers-Node/data/connect-code.txt
```

## Security

- The **connect code contains the secret token**. Anyone who has it controls this node, including running commands on the device, so treat it like a password.
- Traffic between the panel and the node is plain HTTP. Use Tailscale or a private network, or put the node behind an HTTPS reverse proxy and set `lsnode address https://node.example.com`.
- Only open port 3100 to the main panel if you can (firewall rule), not to the whole internet.
- Panel accounts do not exist on the node. Permissions are enforced by the main panel.

## Updating

```bash
cd ~/LocalServers-Node
lsnode stop
git pull
lsnode start
```

Or simply run `lsnode update`.

`server.js` and `mc.js` are the same engine files as the main LocalServers panel (same version number).

## Limits

- A server cannot be moved between nodes. Create it again on the new node.
- The Telegram and WhatsApp bots create servers on the main node.
