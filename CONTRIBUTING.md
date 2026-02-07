# Contributing to tradestation-mcp

Thank you for your interest in contributing! This guide will help you get started.

## Development Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/theelderwand/tradestation-mcp.git
   cd tradestation-mcp
   ```

2. **Create a virtual environment**
   ```bash
   python -m venv .venv

   # Windows
   .venv\Scripts\activate

   # macOS / Linux
   source .venv/bin/activate
   ```

3. **Install in development mode**
   ```bash
   pip install -e ".[dev]"
   ```

4. **Set up your API credentials**
   ```bash
   cp .env.example .env
   # Edit .env with your TradeStation API key and secret
   ```

## Project Structure

```
tradestation-mcp/
├── src/tradestation_mcp/
│   ├── __init__.py          # Package version
│   ├── server.py            # FastMCP server entry point & prompts
│   ├── auth.py              # OAuth2 token manager
│   ├── client.py            # HTTP client wrapper
│   └── tools/
│       ├── __init__.py
│       ├── market_data.py   # 17 market data tools
│       ├── brokerage.py     # 11 brokerage tools
│       └── order_execution.py  # 8 order execution tools
├── tests/                   # Test suite
├── pyproject.toml           # Package metadata & config
├── .env.example             # Credential template
└── README.md
```

## Code Style

This project uses [Ruff](https://docs.astral.sh/ruff/) for linting and formatting:

```bash
# Lint
ruff check src/

# Auto-fix lint issues
ruff check src/ --fix

# Format
ruff format src/
```

All code must pass `ruff check` before merging.

## Adding a New Tool

1. Identify which module it belongs to: `market_data.py`, `brokerage.py`, or `order_execution.py`

2. Add the tool function with the `@mcp.tool()` decorator:
   ```python
   @mcp.tool()
   async def my_new_tool(param: str) -> str:
       """MARKET DATA: Clear description of what this tool does.

       Use this when the user asks about ...

       Args:
           param: Description of the parameter.

       Returns:
           JSON with ...
       """
       client = get_client()
       result = await client.get(f"/v3/some-endpoint/{param}")
       return json.dumps(result, indent=2)
   ```

3. Key conventions:
   - Prefix the docstring with the category: `MARKET DATA:`, `BROKERAGE:`, or `ORDER EXECUTION:`
   - Include "Use this when..." guidance for LLM routing
   - Document all parameters in the `Args:` section
   - Return JSON strings (not dicts) for MCP compatibility

4. Add a test case prompt to `.github/copilot-instructions.md`

## Running Tests

```bash
pytest
```

## Submitting Changes

1. **Fork** the repository
2. **Create a branch** for your feature: `git checkout -b feature/my-feature`
3. **Make your changes** following the code style guidelines
4. **Run linting**: `ruff check src/`
5. **Run tests**: `pytest`
6. **Commit** with a clear message: `git commit -m "Add support for XYZ endpoint"`
7. **Push** to your fork: `git push origin feature/my-feature`
8. **Open a Pull Request** against `main`

## Reporting Issues

- Use [GitHub Issues](https://github.com/theelderwand/tradestation-mcp/issues)
- Include your Python version, OS, and steps to reproduce
- For API-related issues, note whether you're using a live or sim account

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
