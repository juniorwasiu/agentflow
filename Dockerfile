FROM python:3.11-slim

WORKDIR /app

# Install Node.js + system deps
RUN apt-get update && apt-get install -y \
    curl git ca-certificates && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Install pi coding agent
RUN npm install -g @mariozechner/pi-coding-agent

# Install agentflow
COPY . .
RUN pip install --no-cache-dir -e .

# Pi DeepSeek config
RUN mkdir -p /root/.pi
COPY pi-settings.json /root/.pi/settings.json

EXPOSE 8000

CMD ["agentflow", "serve", "--host", "0.0.0.0", "--port", "8000"]
