#!/bin/bash
# SSH Reverse Tunnel using localhost.run (Serveo alternative)

echo "🌐 Setting up SSH Tunnel for Ollama"
echo "===================================="
echo ""
echo "Using: localhost.run (Serveo alternative)"
echo ""
echo "⚠️  IMPORTANT: Copy the URL that appears below!"
echo "   It will look like: https://random-id.lhr.life"
echo ""
echo "Press Ctrl+C to stop the tunnel when done."
echo ""

# Make sure SSH is available
if ! command -v ssh &> /dev/null; then
    echo "❌ SSH not found. Please install openssh-client."
    exit 1
fi

echo "Starting tunnel..."
echo ""

# Try localhost.run (more reliable than serveo)
ssh -R 80:localhost:11434 localhost.run
