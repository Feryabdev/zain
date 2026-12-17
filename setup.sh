#!/bin/bash
# كل الحاجات النزلناها - من history

# 1. Ollama
curl -fsSL https://ollama.com/install.sh | sh

# 2. uv
curl -LsSf https://astral.sh/uv/install.sh | sh
source $HOME/.local/bin/env

# 3. Node.js بي nvm - v24.22.2
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm install 24.22.2
nvm use 24.22.2

# 4. Ollama - شغل و نزل الموديل
ollama serve > ollama.log 2>&1 &
sleep 5
ollama pull qwen3:4b

# 5. مكتبات Python - في مشروع zain
cd /workspaces/zain/zain
uv add ollama openai pydantic python-dotenv rich httpx duckduckgo-search requests beautifulsoup4 langchain-core
uv add --dev ruff pytest

# 6. لسه ما نزلناها - للواتساب - اعملها لما ترجع
# sudo apt install -y ffmpeg
# npm install whatsapp-web.js qrcode-terminal

echo "تم! كل حاجة رجعت!"
