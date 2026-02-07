FROM python:3.12-slim

LABEL maintainer="theelderwand"
LABEL description="TradeStation MCP Server - Model Context Protocol server for TradeStation API"

WORKDIR /app

# Install the package
COPY pyproject.toml README.md LICENSE ./
COPY src/ ./src/

RUN pip install --no-cache-dir .

# Token file will be stored here (mount a volume to persist across restarts)
RUN mkdir -p /root

# Environment variables (must be provided at runtime)
# TS_CLIENT_ID=your_api_key
# TS_CLIENT_SECRET=your_api_secret
# TS_REDIRECT_PORT=3000 (optional, default 3000)

# MCP servers communicate over stdio
ENTRYPOINT ["tradestation-mcp"]
