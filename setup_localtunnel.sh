#!/bin/bash
# Quick setup script for LocalTunnel on Ubuntu

echo "🌐 Setting up LocalTunnel for Ollama"
echo "===================================="
echo ""

# Check if Node.js/npm is installed
if ! command -v npm &> /dev/null; then
    echo "📦 Installing Node.js and npm..."
    sudo apt update
    sudo apt install -y nodejs npm
    echo "✅ Installed!"
else
    echo "✅ npm already installed"
fi

# Install localtunnel
if ! command -v lt &> /dev/null; then
    echo "📦 Installing LocalTunnel..."
    sudo npm install -g localtunnel
    echo "✅ Installed!"
else
    echo "✅ LocalTunnel already installed"
fi

echo ""
echo "🚀 Starting tunnel for Ollama (port 11434)..."
echo ""
echo "⚠️  IMPORTANT: Copy the URL that appears below!"
echo "   It will look like: https://random-word.loca.lt"
echo ""
echo "Note: You may see a warning page on first visit - click 'Continue'"
echo ""
echo "Press Ctrl+C to stop the tunnel when done."
echo ""
echo "Starting in 3 seconds..."
sleep 3

# Start the tunnel
lt --port 11434
