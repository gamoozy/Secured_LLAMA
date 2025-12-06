#!/bin/bash
# Quick setup script for Cloudflare Tunnel on Ubuntu

echo "🌐 Setting up Cloudflare Tunnel for Ollama"
echo "=========================================="
echo ""

# Detect architecture
ARCH=$(uname -m)
if [ "$ARCH" = "x86_64" ]; then
    PACKAGE="cloudflared-linux-amd64.deb"
elif [ "$ARCH" = "aarch64" ] || [ "$ARCH" = "arm64" ]; then
    PACKAGE="cloudflared-linux-arm64.deb"
else
    echo "❌ Unsupported architecture: $ARCH"
    exit 1
fi

# Check if cloudflared is installed
if ! command -v cloudflared &> /dev/null; then
    echo "📦 Installing Cloudflare Tunnel for $ARCH..."
    wget -q "https://github.com/cloudflare/cloudflared/releases/latest/download/$PACKAGE"
    sudo dpkg -i "$PACKAGE"
    rm "$PACKAGE"
    echo "✅ Installed!"
else
    echo "✅ Cloudflare Tunnel already installed"
fi

echo ""
echo "🚀 Starting tunnel for Ollama (port 11434)..."
echo ""
echo "⚠️  IMPORTANT: Copy the URL that appears below!"
echo "   It will look like: https://random-words.trycloudflare.com"
echo ""
echo "Press Ctrl+C to stop the tunnel when done."
echo ""
echo "Starting in 3 seconds..."
sleep 3

# Start the tunnel
cloudflared tunnel --url http://localhost:11434
