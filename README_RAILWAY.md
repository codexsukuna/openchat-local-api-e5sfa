# Deploy OpenChat Local Public API on Railway

Deploy this folder to Railway to get a **public HTTPS API URL with zero login** that works with:
- The **OpenChat Local Android APK** (auto-connects once you save your Railway URL in the app)
- **Any external project** via standard OpenAI-compatible REST API (`POST /v1/chat/completions`)

## Quick Deploy Steps
1. Paste your GitHub + Railway API tokens in OpenChat Local -> **API URL** -> **Auto-Setup with Token**.
2. Railway builds the `Dockerfile` (`llama-server` + `Josiefied Qwen3 1.7B Abliterated`, 16K context).
3. Copy your public `https://xxxx.up.railway.app` URL into any other project or let the APK auto-connect.
