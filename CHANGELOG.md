# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-02-06

### Added

- **36 MCP Tools** across three categories:
  - **Market Data** (17 tools): quote snapshots, historical bars, streaming bars/quotes/ticks, option chains, option expirations/strikes/spreads/risk-reward, market depth (L2), symbol search & autocomplete, crypto symbol listing
  - **Brokerage** (11 tools): accounts, balances (current & BOD), positions, orders (today & historical), order/position streaming
  - **Order Execution** (8 tools): confirm/place/replace/cancel orders, group orders (OCO & Bracket), activation triggers, routing destinations
- **5 MCP Prompts** for common workflows: `check_portfolio`, `get_stock_price`, `place_trade`, `analyze_options`, `daily_summary`
- **OAuth2 Authentication** with automatic browser-based login and token refresh
- **Token Persistence** at `~/.tradestation_mcp_tokens.json` with automatic refresh (tokens expire every 20 minutes)
- **Smart Account Resolution** — brokerage tools auto-detect accounts when IDs are omitted
- **Streaming Support** via time-bounded collection windows for real-time market data and order updates
- **Rich Tool Descriptions** with domain tags for accurate LLM routing
- Configuration support for VS Code, Claude Desktop, and GitHub Copilot CLI

[1.0.0]: https://github.com/theelderwand/tradestation-mcp/releases/tag/v1.0.0
