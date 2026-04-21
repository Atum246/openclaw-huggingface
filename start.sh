#!/bin/bash

echo "🚀 Starting OpenClaw on Hugging Face Spaces..."

# Restore from backup
echo "📥 Restoring workspace..."
python3 /app/backup.py --restore

# Set environment defaults
export OPENCLAW_LLM_API_KEY="${OPENCLAW_LLM_API_KEY:-}"
export OPENCLAW_LLM_MODEL="${OPENCLAW_LLM_MODEL:-openrouter/google/gemma-4-31b-it:free}"

# Configure OpenClaw if not configured
if [ ! -f ~/.openclaw/config.json ]; then
    echo "⚙️  Configuring OpenClaw..."
    openclaw config set gateway.mode local 2>/dev/null
    openclaw config set models.default "${OPENCLAW_LLM_MODEL}" 2>/dev/null
    if [ -n "${OPENCLAW_LLM_API_KEY}" ]; then
        openclaw config set models.apiKey "${OPENCLAW_LLM_API_KEY}" 2>/dev/null
    fi
    echo "✅ Configuration complete"
fi

# Start backup daemon
echo "💾 Starting backup daemon..."
python3 /app/backup.py &

# Hugging Face Spaces uses port 7860
GATEWAY_PORT="${PORT:-7860}"

# Start OpenClaw gateway
echo "🤖 Starting OpenClaw gateway on port ${GATEWAY_PORT}..."
openclaw gateway --port ${GATEWAY_PORT}

# Keep the container running
wait