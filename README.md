# 📈 Stock Market Performance Analysis 2023-2025

A complete end-to-end data analytics project analyzing 5 major tech stocks using Python, PostgreSQL, and Power BI.

\---

## 📌 Project Overview

This project analyzes the performance of 5 major tech stocks — **AAPL, AMZN, GOOGL, MSFT, and TSLA** — across 2+ years of trading data (2023–2025). The goal was to uncover trends, compare performance, measure risk, and present insights through an interactive dashboard.

\---

## 🛠️ Tools \& Technologies

|Tool|Purpose|
|-|-|
|Python|Data collection and feature engineering|
|yfinance|Live stock data extraction from Yahoo Finance|
|pandas|Data manipulation and transformation|
|SQLAlchemy|Loading data from Python into PostgreSQL|
|PostgreSQL|Data storage and SQL analysis|
|pgAdmin 4|Database management|
|Power BI|Interactive dashboard and visualization|

\---

## Project Structure

```
stock-market-analytics-dashboard/
│
├── python/
│   └── stock\_analysis.py        # Main Python script
│
├── sql/
│   ├── q1\_avg\_closing\_price.sql
│   ├── q2\_highest\_single\_day\_gain.sql
│   ├── q3\_good\_bad\_neutral\_days.sql
│   ├── q4\_most\_traded\_stock.sql
│   ├── q5\_rank\_by\_avg\_return.sql
│   └── q6\_top3\_best\_days\_per\_stock.sql
│
├── dashboard/
│   └── stock\_market\_dashboard.pbix
│
└── README.md
```

\---

## Project Workflow

```
yfinance API → Download live stock data
      ↓
Python → Feature Engineering
      ↓
PostgreSQL → Load and query data
      ↓
Power BI → Interactive dashboard
```

\---

## Python — Feature Engineering

Live stock data was downloaded using the `yfinance` library. The following new columns were engineered from raw data:

|Feature|Formula|Purpose|
|-|-|-|
|Daily Return|`pct\_change() \* 100`|% price change day to day|
|7-Day Rolling Average|`rolling(7).mean()`|Smooth trend line|
|15-Day Volatility|`rolling(15).std()`|Short term risk|
|30-Day Volatility|`rolling(30).std()`|Medium term risk|

\---

## SQL — Business Questions Answered

|#|Question|Concept Used|
|-|-|-|
|1|What is the average closing price per stock?|`AVG()`|
|2|Which stock had the highest single day gain?|Subquery|
|3|Categorize each day as Good, Bad or Neutral|`CASE WHEN`|
|4|Which stock was most traded on average?|`AVG()` on Volume|
|5|Rank stocks by average daily return|`RANK()`, CTE|
|6|Top 3 best performing days per stock|`ROW\_NUMBER()`, `PARTITION BY`|

\---

## Power BI Dashboard

The dashboard contains 6 visuals:

* **Stock Price Trends 2023-2025** — Line chart comparing all 5 stocks over time
* **Average Daily Return by Stock** — Which stock gave best returns
* **Most Traded Stock by Volume** — Trading activity comparison
* **7-Day Rolling Average** — Smooth trend line per stock
* **Volatility by Stock** — Risk comparison across stocks
* **KPI Cards** — Best day gain, worst day drop, total trading days

\---

## Key Insights

* **GOOGL** delivered the highest average daily return
* **TSLA** was the most traded and most volatile stock
* **MSFT** showed the most stable and consistent growth
* **April 9, 2025** was the best single trading day — TSLA gained **+22.69%**
* **751 trading days** analyzed across 2023–2025

\---

## How to Run This Project

**Step 1 — Install dependencies:**

```bash
pip install yfinance pandas sqlalchemy psycopg2-binary
```

**Step 2 — Run Python script:**

```bash
python stock\_analysis.py
```

**Step 3 — Set up PostgreSQL:**

* Create a database named `stock\_market`
* Update connection string in the script with your password

**Step 4 — Open Power BI:**

* Open `stock\_market\_dashboard.pbix`
* Update PostgreSQL connection with your credentials

\---

## Author

**Haider Asim** 

