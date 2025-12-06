# Alternatives to Ngrok - Make Localhost Public

## 1. LocalTunnel (Easiest - No Account Required)
```bash
# Install
npm install -g localtunnel

# Start Ollama tunnel
lt --port 11434 --subdomain akao-ollama

# You'll get a URL like: https://akao-ollama.loca.lt
```

**Pros**: Free, no account, simple
**Cons**: Random subdomain if not specified, may show warning page

---

## 2. Cloudflare Tunnel (Recommended - Free & Fast)
```bash
# Install
wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb
sudo dpkg -i cloudflared-linux-amd64.deb

# Quick tunnel (no account)
cloudflared tunnel --url http://localhost:11434

# You'll get: https://random-name.trycloudflare.com
```

**Pros**: Very fast, reliable, free
**Cons**: Random URL changes each time

**With Cloudflare Account (Permanent URL)**:
```bash
# Login
cloudflared tunnel login

# Create tunnel
cloudflared tunnel create akao-ollama

# Route it
cloudflared tunnel route dns akao-ollama ollama.yourdomain.com

# Run it
cloudflared tunnel run akao-ollama
```

---

## 3. localhost.run (SSH-Based - No Installation)
```bash
# Just use SSH (no install needed)
ssh -R 80:localhost:11434 localhost.run

# You'll get: https://random-id.lhr.life
```

**Pros**: No installation, works everywhere, reliable
**Cons**: Random subdomain

**Alternative SSH tunnels:**
```bash
# Try these if localhost.run is down:
ssh -R 80:localhost:11434 nokey@localhost.run
ssh -R 80:localhost:11434 tunnel.pyjam.as
```

**Note**: Serveo.net is currently down, use localhost.run instead

---

## 4. Bore (Modern & Simple)
```bash
# Install
wget https://github.com/ekzhang/bore/releases/download/v0.5.0/bore-v0.5.0-x86_64-unknown-linux-musl.tar.gz
tar -xzf bore-v0.5.0-x86_64-unknown-linux-musl.tar.gz
sudo mv bore /usr/local/bin/

# Run
bore local 11434 --to bore.pub

# You'll get: bore.pub:PORT
```

**Pros**: Fast, modern, simple
**Cons**: Changes port number

---

## 5. Telebit (Good for Long-term)
```bash
# Install
curl https://get.telebit.io/ | bash

# Run
telebit http 11434

# Follow prompts to get your URL
```

---

## 6. Pagekite (Reliable & Established)
```bash
# Install
curl -O https://pagekite.net/pk/pagekite.py
python3 pagekite.py

# Run
python3 pagekite.py 11434 yourname.pagekite.me
```

**Note**: Free trial, then paid

---

## 7. Expose (Simple & Free)
```bash
# Install
npm install -g @expo/expose

# Run
expose 11434

# Get your URL
```

---

## 8. FRP (Fast Reverse Proxy - Self-hosted Option)
If you have a VPS:

**On VPS:**
```bash
wget https://github.com/fatedier/frp/releases/download/v0.52.0/frp_0.52.0_linux_amd64.tar.gz
tar -xzf frp_0.52.0_linux_amd64.tar.gz
cd frp_0.52.0_linux_amd64

# Edit frps.ini
cat > frps.ini << EOF
[common]
bind_port = 7000
EOF

./frps -c frps.ini
```

**On Ubuntu (home machine):**
```bash
# Edit frpc.ini
cat > frpc.ini << EOF
[common]
server_addr = YOUR_VPS_IP
server_port = 7000

[ollama]
type = tcp
local_ip = 127.0.0.1
local_port = 11434
remote_port = 11434
EOF

./frpc -c frpc.ini
```

Access via: `http://YOUR_VPS_IP:11434`

---

## 9. SSH Port Forwarding (If you have VPS)
```bash
# Forward local port to VPS
ssh -R 11434:localhost:11434 user@your-vps-ip

# Keep alive
ssh -R 11434:localhost:11434 -N -o ServerAliveInterval=60 user@your-vps-ip &
```

Access via: `http://your-vps-ip:11434`

---

## 10. Tailscale (Best for Private Networks)
```bash
# Install
curl -fsSL https://tailscale.com/install.sh | sh

# Login
sudo tailscale up

# Share
tailscale serve https / http://localhost:11434
```

Access from any device on your Tailscale network!

---

## RECOMMENDED SOLUTIONS FOR YOUR USE CASE:

### Option A: Cloudflare Tunnel (Best Free Option)
```bash
cloudflared tunnel --url http://localhost:11434
```
- Fast, reliable, free
- No account needed for quick tunnel
- Copy the URL it gives you

### Option B: LocalTunnel (Simplest)
```bash
npm install -g localtunnel
lt --port 11434
```
- Simplest to set up
- No configuration needed

### Option C: Change API to Use localhost (Best for Local Deployment)
Since you're deploying on the Ubuntu machine, just use `http://localhost:11434`

---

## Quick Setup Instructions for Cloudflare Tunnel:

```bash
# 1. Install
wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb
sudo dpkg -i cloudflared-linux-amd64.deb

# 2. Make sure Ollama is running
ollama serve &

# 3. Start tunnel
cloudflared tunnel --url http://localhost:11434

# 4. Copy the URL it shows (e.g., https://random-word-1234.trycloudflare.com)

# 5. Update main.py with that URL
```

Then you can use that URL in your API!

---

## Security Note:
⚠️ When exposing Ollama publicly, consider:
- Adding authentication
- Rate limiting
- Firewall rules
- Only exposing when needed
- Using VPN/Tailscale for private access

For production, Tailscale or VPN is most secure!
