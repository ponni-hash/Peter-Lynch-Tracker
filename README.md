# Peter Lynch Valuation Tracker — Indian Stocks

A Python tool that generates an Excel spreadsheet with **Peter Lynch valuation metrics** for NSE-listed Indian stocks. Data is auto-fetched from Yahoo Finance and all cells except the Symbol column are protected from accidental modification.

## What is Peter Lynch Valuation?

Peter Lynch's approach values a stock by comparing its **P/E ratio** to its **earnings growth rate**:

| Metric | Formula |
|---|---|
| **Fair Value** | `EPS × (EPS Growth% + Dividend Yield%)` |
| **PEG Ratio** | `P/E Ratio ÷ EPS Growth%` |
| **Earnings Line** | `EPS Growth% + Dividend Yield%` |

- **PEG < 1** → Undervalued (growth is cheaper than what you're paying)
- **PEG = 1** → Fairly valued
- **PEG > 2** → Overvalued

## Spreadsheet Preview

| Symbol | CMP | Growth% | P/E | PEG | Fair Value | Upside% | Verdict |
|---|---|---|---|---|---|---|---|
| AXISBANK | 1199 | 16.2% | 14.2 | 0.88 | 2037 | 69.9% | BUY |
| NTPC | 361 | 20.1% | 20.0 | 0.99 | 1085 | 200.7% | BUY |
| HDFCBANK | 751 | 12.6% | 16.8 | 1.33 | 2690 | 257.9% | HOLD |

## Prerequisites

- **Python 3.10+** — [Download Python](https://www.python.org/downloads/)
- **Internet connection** — required to fetch live stock data from Yahoo Finance
- **Windows** — `update.bat` is Windows-specific (the Python script works on any OS)

## Installation

```bash
# Clone the repository
git clone https://github.com/ponni-hash/Peter-Lynch-Tracker.git
cd Peter-Lynch-Tracker

# Create and activate virtual environment
python -m venv venv
venv\Scripts\activate          # Windows
# source venv/bin/activate     # macOS/Linux

# Install dependencies
pip install -r requirements.txt
```

## Usage

### Create a new workbook

```bash
# With default Nifty 20 stocks + IT, Banking, FMCG sectors (39 stocks)
python tracker.py create

# With custom symbols
python tracker.py create -s RELIANCE TCS INFY HDFCBANK
```

This generates `Peter_Lynch_Tracker.xlsx` in the project folder.

### Update data in existing workbook

```bash
python tracker.py update
```

Fetches latest prices, EPS, growth estimates and recalculates all metrics.

### Add a stock

```bash
python tracker.py add WIPRO
```

### Remove a stock

```bash
python tracker.py remove WIPRO
```

### One-click update (Windows)

Double-click `update.bat` or run:

```cmd
update.bat
```

## Auto-Update via Windows Task Scheduler

1. Open **Task Scheduler** (search in Start menu)
2. Click **Create Basic Task**
3. Name it `Peter Lynch Tracker Update`
4. Trigger: **Daily** (set your preferred time, e.g., 6:00 PM after market close)
5. Action: **Start a Program**
6. Browse to `update.bat` in your project folder
7. Finish

The spreadsheet will auto-update every trading day.

## Cell Protection

Only the **yellow Symbol cells** (Column B) are editable. All data cells are locked with password `lynch2024` to prevent accidental modification. To unprotect: Review → Unprotect Sheet in Excel.

## Spreadsheet Columns

| Column | Description |
|---|---|
| Symbol | NSE ticker symbol (editable) |
| Company Name | Full company name (auto-fetched) |
| Sector | Business sector (auto-fetched) |
| CMP (Rs) | Current market price |
| EPS TTM (Rs) | Trailing twelve months earnings per share |
| EPS Growth % | Blended growth estimate (analyst + forward EPS) |
| P/E Ratio | Price to earnings ratio |
| Fwd P/E | Forward price to earnings ratio |
| PEG Ratio | P/E ÷ Growth rate |
| Div Yield % | Dividend yield percentage |
| Earnings Line | Growth% + Div Yield% |
| Fair Value (Rs) | Peter Lynch fair value estimate |
| Analyst Target | Mean analyst price target |
| Upside % | (Fair Value − CMP) ÷ CMP × 100 |
| Verdict | Valuation verdict (see below) |
| Last Updated | Timestamp of last data refresh |

## Verdict Criteria

| Verdict | Condition |
|---|---|
| **STRONG BUY** | PEG < 0.5 and upside > 20% |
| **BUY** | PEG < 1 |
| **HOLD** | PEG 1 – 1.5 |
| **FAIR VALUE** | PEG 1.5 – 2 |
| **OVERVALUED** | PEG > 2 |
| **SLOW GROWTH** | Positive but low/negative earnings trend |
| **DECLINING** | Negative earnings growth |
| **LOSS MAKING** | Company reporting net losses |

## Data Sources

- **Yahoo Finance** via [yfinance](https://github.com/ranaroussi/yfinance)
- Growth estimates use a **blended approach**:
  - 60% analyst consensus (next fiscal year)
  - 40% forward EPS derived growth

## Limitations

- Peter Lynch formula works best for **consistent earners** (FMCG, IT services, banks)
- **Cyclical stocks** (metals, oil) and **high-debt companies** may give misleading results
- Use as a **screening filter**, not a definitive valuation
- Always cross-check with balance sheet, cash flows, and sector outlook

## Disclaimer

This tool is for **educational and personal use only**. It is **not financial advice**. Do your own research before making any investment decisions.

## License

MIT
