# Security Policy

## ⚠️ Important: This Server Places Real Orders

This MCP server connects to **TradeStation's production API**. All orders placed through `place_order` and `place_group_order` are **real, live orders** that will execute in the market.

## Token Storage

OAuth tokens (including refresh tokens) are stored in plaintext at:
```
~/.tradestation_mcp_tokens.json
```

This file contains your refresh token, which can be used to obtain new access tokens and access your brokerage account. Protect this file:

- Ensure your home directory has appropriate permissions
- Do not commit this file to version control (it's in `.gitignore`)
- Delete this file to revoke access: the server will prompt re-authentication on next launch

## Environment Variables

Your API credentials (`TS_CLIENT_ID`, `TS_CLIENT_SECRET`) should never be committed to version control:

- Use `.env` files (excluded via `.gitignore`)
- Use environment variables or secret managers in production
- Never hardcode credentials in source files

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| 1.x     | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security vulnerability, please report it responsibly:

1. **Do NOT** open a public GitHub issue
2. Email: **[Create a private security advisory](https://github.com/theelderwand/tradestation-mcp/security/advisories/new)** on GitHub
3. Include:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

You should receive a response within **48 hours**. We will work with you to understand and address the issue before any public disclosure.

## Best Practices for Users

1. **Use tool restrictions** in your MCP client to prevent unintended order placement:
   ```bash
   # Allow all tools except order placement
   copilot --allow-tool 'tradestation' --deny-tool 'tradestation(place_order)' --deny-tool 'tradestation(place_group_order)'
   ```

2. **Review orders before confirming** — always use `confirm_order` before `place_order`

3. **Use a sim account** for testing when possible

4. **Monitor your positions** — LLMs can make mistakes; always verify trades independently

5. **Rotate refresh tokens** — contact TradeStation Client Experience to enable refresh token rotation (30-minute expiry)
