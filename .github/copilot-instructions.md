# TradeStation MCP Server — Test Case Prompts

Use these prompts to validate every tool in the TradeStation MCP server. Run them sequentially or by category. **41/43 tools** should pass; 2 market depth tools require Level 2 data entitlement.

---

## 1. Market Data — Quote Snapshots

### Test 1.1: Single equity quote
```
What is the current stock price of MSFT?
```
**Expected:** Returns quote with Last, Bid, Ask, Volume, etc.

### Test 1.2: Multi-symbol quote
```
Get me quote snapshots for AAPL, GOOGL, and AMZN.
```
**Expected:** Returns quotes for all 3 symbols.

### Test 1.3: Index quote
```
What is the close price of $SPXW.X?
```
**Expected:** Returns index close/last price.

---

## 2. Market Data — Historical Bars

### Test 2.1: Daily bars
```
Show me MSFT daily bars for the last 10 trading days.
```
**Expected:** Returns 10 daily OHLCV bars.

### Test 2.2: Intraday bars
```
Get 5-minute bars for AAPL for the last 20 bars.
```
**Expected:** Returns 20 five-minute OHLCV bars.

### Test 2.3: Weekly bars
```
Show me weekly bars for SPY going back 12 weeks.
```
**Expected:** Returns 12 weekly OHLCV bars.

---

## 3. Market Data — Symbol Details & Crypto

### Test 3.1: Symbol details
```
Get symbol details for TSLA.
```
**Expected:** Returns description, exchange, category, currency, contract size, etc.

### Test 3.2: Crypto symbol names
```
List all available cryptocurrency trading pairs.
```
**Expected:** Returns array of crypto pairs (BTCUSD, ETHUSD, etc.).

---

## 4. Market Data — Options Tools

### Test 4.1: Option expirations
```
What are the available option expiration dates for AAPL?
```
**Expected:** Returns list of expiration dates with types (Weekly, Monthly, etc.).

### Test 4.2: Option strikes
```
Get the option strikes for SPY expiring this Friday.
```
**Expected:** Returns array of strike prices.

### Test 4.3: Option spread types
```
What option spread types are available on TradeStation?
```
**Expected:** Returns spread type definitions (Single, Vertical, Calendar, etc.).

### Test 4.4: Option risk/reward
```
Analyze the risk/reward for buying 1 AAPL call at the nearest expiration, at-the-money strike.
```
**Expected:** Returns max gain, max loss, breakeven points, probability analysis.

### Test 4.5: Stream option chain
```
Stream the option chain for MSFT at the nearest weekly expiration.
```
**Expected:** Returns calls and puts with Greeks (Delta, Gamma, Theta, Vega), bid/ask, volume, OI.

### Test 4.6: Stream option quotes
```
Stream option quotes for AAPL 250321C200.
```
**Expected:** Returns live option quote data (bid, ask, last, volume, Greeks).

---

## 5. Market Data — Streaming Tools

### Test 5.1: Stream quotes
```
Stream live quotes for MSFT for 5 seconds.
```
**Expected:** Returns real-time quote snapshots.

### Test 5.2: Stream bars
```
Stream 1-minute bars for AAPL for 5 seconds.
```
**Expected:** Returns real-time bar data.

### Test 5.3: Stream tick bars
```
Stream tick bars for TSLA (128 ticks per bar) for 5 seconds.
```
**Expected:** Returns tick-aggregated bars.

### Test 5.4: Stream market depth quotes (L2 required)
```
Stream market depth quotes for MSFT for 5 seconds.
```
**Expected:** Returns Level 2 order book data. **May return 401 if account lacks L2 entitlement — this is expected, not a bug.**

### Test 5.5: Stream market depth aggregates (L2 required)
```
Stream market depth aggregates for AAPL for 5 seconds.
```
**Expected:** Returns aggregated depth of market data. **May return 401 if account lacks L2 entitlement — this is expected, not a bug.**

---

## 6. Market Data — Symbol Search

### Test 6.1: Suggest symbols (autocomplete)
```
Suggest symbols matching "TSLA".
```
**Expected:** Returns matching symbols with names, exchanges, asset types.

### Test 6.2: Structured symbol search
```
Search for stock symbols in the Technology sector on NASDAQ.
```
**Expected:** Returns filtered list of technology stocks on NASDAQ.

---

## 7. Brokerage — Accounts & Balances

### Test 7.1: List accounts
```
List all my TradeStation accounts.
```
**Expected:** Returns account IDs, types (Futures, Margin, Cash), and statuses.

### Test 7.2: Account balances (auto-resolve)
```
What are my current account balances?
```
**Expected:** Auto-discovers accounts and returns cash, equity, buying power for each.

### Test 7.3: Account balances (specific)
```
Get balances for account YOUR_ACCOUNT_ID.
```
**Expected:** Returns balances for the specified account only.

### Test 7.4: Beginning-of-day balances
```
Show me my beginning-of-day balances for all accounts.
```
**Expected:** Returns BOD snapshot balances.

---

## 8. Brokerage — Positions & Orders

### Test 8.1: Current positions (all)
```
What positions do I currently hold?
```
**Expected:** Returns all open positions across all accounts.

### Test 8.2: Current positions (filtered by symbol)
```
Show my positions in SPXW options only.
```
**Expected:** Returns only SPXW-related positions.

### Test 8.3: Today's orders
```
Show me all of today's orders.
```
**Expected:** Returns today's orders with status, fill info, etc.

### Test 8.4: Order by ID
```
Get details for order ID 1233175431.
```
**Expected:** Returns full order details for the specified order. *(Replace with a valid order ID from your account.)*

### Test 8.5: Historical orders
```
Show my historical orders for the past 7 days.
```
**Expected:** Returns filled/cancelled/rejected orders from last 7 days.

### Test 8.6: Historical order by ID
```
Get historical details for order 1233175431.
```
**Expected:** Returns order history for the specified ID. *(Replace with a valid order ID.)*

---

## 9. Brokerage — Streaming Tools

### Test 9.1: Stream orders
```
Stream my order updates for 5 seconds.
```
**Expected:** Returns real-time order status updates (snapshots + heartbeats).

### Test 9.2: Stream positions
```
Stream my position updates for 5 seconds.
```
**Expected:** Returns real-time position data with P&L updates.

### Test 9.3: Stream orders by ID
```
Stream updates for order 1233175431 for 5 seconds.
```
**Expected:** Returns status updates for the specific order. *(Replace with a valid order ID.)*

---

## 10. Order Execution — Preview & Reference

### Test 10.1: Confirm market order
```
Preview a market order to buy 10 shares of AAPL. Do NOT place the order.
```
**Expected:** Returns estimated cost, commission, and order summary. No order placed.

### Test 10.2: Confirm limit order
```
Preview a limit order to buy 5 shares of MSFT at $350.00. Do NOT place the order.
```
**Expected:** Returns estimated cost with limit price details. No order placed.

### Test 10.3: Activation triggers
```
What conditional order activation trigger types are available?
```
**Expected:** Returns list of triggers (price crosses, bid/ask-based, etc.) with supported asset types.

### Test 10.4: Order routes
```
What order routing destinations are available?
```
**Expected:** Returns available routes (Intelligent, various ECNs/exchanges) with supported asset types.

---

## 11. Order Execution — Place / Replace / Cancel

> ⚠️ **WARNING:** Tests 11.1–11.3 place REAL orders. Run during market hours for full lifecycle validation. After-hours orders may be rejected with "No Day orders after 4:00PM Eastern" — this is expected behavior.

### Test 11.1: Place order
```
Buy 1 share of AAPL at a limit price of $100.00 for account YOUR_ACCOUNT_ID. Confirm first, then place.
```
**Expected:** Confirm returns preview → Place returns OrderID. May get rejected after hours.

### Test 11.2: Replace order
```
Modify order [ORDER_ID_FROM_11.1] to change the limit price to $95.00.
```
**Expected:** Returns confirmation of modification. Requires an open order — may fail if 11.1 was rejected.

### Test 11.3: Cancel order
```
Cancel order [ORDER_ID_FROM_11.1].
```
**Expected:** Returns cancellation confirmation. Requires an open order — may fail if 11.1 was rejected.

---

## 12. Order Execution — Group Orders

### Test 12.1: Confirm OCO group order
```
Preview an OCO order group for account YOUR_ACCOUNT_ID: Leg 1 — Limit sell 1 AAPL at $300, Leg 2 — Stop sell 1 AAPL at $250. Both DAY duration. Do NOT place.
```
**Expected:** Returns confirmations for both legs with estimated costs. No order placed.

### Test 12.2: Confirm bracket group order
```
Preview a bracket order for account YOUR_ACCOUNT_ID: Entry — Buy 1 MSFT at market, Take profit — Sell 1 MSFT limit at $500, Stop loss — Sell 1 MSFT stop at $350. Do NOT place.
```
**Expected:** Returns confirmations for all 3 legs. No order placed.

---

## 13. MCP Prompts Validation

### Test 13.1: check_portfolio prompt
```
Use the check_portfolio prompt to analyze my current portfolio.
```
**Expected:** Orchestrates get_accounts → get_balances → get_positions to show full portfolio overview.

### Test 13.2: get_stock_price prompt
```
Use the get_stock_price prompt for NVDA.
```
**Expected:** Returns current NVDA price using get_quote_snapshots.

### Test 13.3: place_trade prompt
```
Use the place_trade prompt to preview buying 5 shares of GOOGL at market price.
```
**Expected:** Uses confirm_order to preview the trade. Should NOT place the order without explicit confirmation.

### Test 13.4: analyze_options prompt
```
Use the analyze_options prompt for AAPL options.
```
**Expected:** Uses get_option_expirations, get_option_strikes, stream_option_chain to present options analysis.

### Test 13.5: daily_summary prompt
```
Use the daily_summary prompt to give me a daily trading summary.
```
**Expected:** Orchestrates accounts, balances, positions, and orders tools for a comprehensive daily summary.

---

## Test Results Scorecard

| # | Category | Tests | Expected |
|---|----------|-------|----------|
| 1 | Quote Snapshots | 3 | All pass |
| 2 | Historical Bars | 3 | All pass |
| 3 | Symbol Details & Crypto | 2 | All pass |
| 4 | Options Tools | 6 | All pass |
| 5 | Streaming Tools | 5 | 3 pass, 2 skip (L2) |
| 6 | Symbol Search | 2 | All pass |
| 7 | Accounts & Balances | 4 | All pass |
| 8 | Positions & Orders | 6 | All pass |
| 9 | Brokerage Streaming | 3 | All pass |
| 10 | Order Preview & Reference | 4 | All pass |
| 11 | Place/Replace/Cancel | 3 | All pass (market hours) |
| 12 | Group Orders | 2 | All pass |
| 13 | MCP Prompts | 5 | All pass |
| **Total** | | **48** | **46 pass, 2 skip** |
