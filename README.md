---
title: OpenClaw AI Assistant
emoji: 🤖
colorFrom: green
colorTo: purple
sdk: docker
pinned: false
license: mit
---

# 🤖 OpenClaw AI Assistant on Hugging Face Spaces

Your always-on AI assistant with auto-backup!

## ✨ Features

- ✅ OpenClaw running on Hugging Face Spaces (free tier)
- ✅ Auto-backup every 2 minutes to GitHub Gist
- ✅ Auto-restore on startup — never lose data
- ✅ Free AI model (Google Gemma 4)
- ✅ Easy deployment — just click and go!

---

## 🚀 Quick Start

### Step 1: Duplicate this Space

1. Click **"Duplicate this Space"** button at the top
2. Make it **Public** (free tier)
3. Click **"Duplicate"**

### Step 2: Add Secrets

In your duplicated Space, go to **Settings** → **Secrets** and add:

| Secret | Value | Required |
|--------|-------|----------|
| `OPENCLAW_LLM_API_KEY` | Your OpenRouter API key | ✅ Yes |
| `GITHUB_GIST_TOKEN` | Your GitHub token for backup | ✅ Yes |
| `OPENCLAW_LLM_MODEL` | `openrouter/google/gemma-4-31b-it:free` | Optional |

### Step 3: Build and Run

1. Click **"Build & Run"**
2. Wait 2-3 minutes for the build
3. Your OpenClaw will be live!

---

## 🔑 Get Your API Keys

### OpenRouter Key (Free)

1. Go to: https://openrouter.ai/keys
2. Sign up free
3. Create API key
4. Copy and add to Space secrets

### GitHub Token (for backup)

1. Go to: https://github.com/settings/tokens
2. Create new token (classic)
3. Name it: `OpenClaw Backup`
4. **ONLY check:** ☑️ `gist`
5. Create and copy token
6. Add to Space secrets

---

## 🌐 Access Your OpenClaw

Once your Space is running, your OpenClaw will be at:
```
https://huggingface.co/spaces/YOUR_USERNAME/openclaw-huggingface
```

The web interface will be available there!

---

## 🔄 How It Works

### Auto-Backup Every 2 Minutes

- Your workspace backs up to GitHub Gist automatically
- Check your backups at: https://gist.github.com
- Look for gist: "OpenClaw Workspace Backup"

### Auto-Restore on Startup

- When Hugging Face Spaces restarts your container, workspace is restored
- Never lose your conversations or data
- Completely automatic

---

## 📝 Environment Variables

You can also add these as Secrets:

| Variable | Description | Default |
|----------|-------------|---------|
| `OPENCLAW_LLM_API_KEY` | OpenRouter API key | (required) |
| `OPENCLAW_LLM_MODEL` | AI model to use | `openrouter/google/gemma-4-31b-it:free` |
| `GITHUB_GIST_TOKEN` | GitHub token for backup | (required) |

---

## 💡 Tips

### Changing AI Model

1. Go to your Space → Settings → Secrets
2. Update `OPENCLAW_LLM_MODEL`
3. Click **"Build & Run"** again

See free models at: https://openrouter.ai/models?free=true

### Check Backup Status

```bash
# Check Space logs for backup messages
# Look for:
# ✅ Backup created!
# ✅ Backup updated!
```

### View Backup Data

1. Go to: https://gist.github.com
2. Find "OpenClaw Workspace Backup"
3. Download and extract `workspace-backup.tar.gz`

---

## 🚨 Troubleshooting

### Space won't build

1. Check Dockerfile is correct
2. Check build logs for errors
3. Make sure secrets are set

### Backup not working

1. Check `GITHUB_GIST_TOKEN` is set
2. Check token has `gist` scope
3. Check GitHub gists for new gist

### Can't access web interface

1. Wait 2-3 minutes after build
2. Check Space status
3. Check logs for errors

---

## 📊 Hugging Face Spaces Free Tier

- ✅ Public Spaces: Free
- ✅ 2 CPU cores
- ✅ 16GB RAM
- ✅ Unlimited time (no sleep!)
- ✅ Perfect for AI apps

---

## 🎯 Next Steps

### Customize OpenClaw

Create files in the workspace:
- `SOUL.md` — Personality
- `IDENTITY.md` — Identity
- `USER.md` — User info
- `MEMORY.md` — Long-term memory

These get auto-backed up!

### Add More Channels

Add as secrets:
- `TELEGRAM_BOT_TOKEN`
- `TELEGRAM_USER_ID`
- `WHATSAPP_ENABLED=true`
- `DISCORD_TOKEN`

---

## 📚 Resources

- **OpenClaw Docs:** https://docs.openclaw.ai
- **Hugging Face Docs:** https://huggingface.co/docs/hub/spaces
- **OpenRouter:** https://openrouter.ai

---

## 🎉 Enjoy Your AI Assistant!

Your OpenClaw is now running on Hugging Face Spaces with:
- ✅ Automatic backups
- ✅ Automatic restore
- ✅ Free hosting
- ✅ Never lose data

---

Made with ❤️ for the Hugging Face community