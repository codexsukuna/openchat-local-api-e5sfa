FROM node:22-bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl tar libgomp1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install llama.cpp server binary
RUN mkdir -p /opt/llama-bin \
    && curl -fsSL "https://github.com/ggml-org/llama.cpp/releases/download/b13171/llama-b13171-bin-ubuntu-x64.tar.gz" -o /tmp/llama.tar.gz \
    && tar -xzf /tmp/llama.tar.gz -C /opt/llama-bin \
    && rm -f /tmp/llama.tar.gz

# Pre-bundle Josiefied Qwen3 1.7B Abliterated (<1GB)
RUN mkdir -p /opt/models \
    && curl -fsSL "https://huggingface.co/mradermacher/Josiefied-Qwen3-1.7B-abliterated-v1-GGUF/resolve/main/Josiefied-Qwen3-1.7B-abliterated-v1.Q3_K_S.gguf" -o /opt/models/model.gguf

COPY package.json ./
RUN npm install --omit=dev

COPY server.mjs ./

ENV PORT=8080
ENV LLAMA_BIN_DIR=/opt/llama-bin
ENV MODEL_PATH=/opt/models/model.gguf

EXPOSE 8080
CMD ["node", "server.mjs"]
