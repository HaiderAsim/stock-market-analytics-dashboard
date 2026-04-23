import pandas as pd
import yfinance as yf
from sqlalchemy import create_engine

trickers = ['AAPL', 'MSFT', 'GOOGL', 'AMZN', 'TSLA']
df = yf.download(trickers, start = '2023-01-01', end = '2025-12-31')

df.columns= ['_'.join(col) for col in df.columns]
df.reset_index(inplace=True)
# print(df.head())
# print(df.shape)

cols_to_keep = ['Date'] + [col for col in df.columns if col.startswith('Close') or col.startswith('Volume')]
df = df[cols_to_keep]
print(df.columns.tolist())

tickers = ['AAPL', 'MSFT', 'GOOGL', 'AMZN', 'TSLA']
for ticker in tickers:
    df[f'Daily_Return_{ticker}'] = df[f'Close_{ticker}'].pct_change() * 100
    df[f'RollingAvg_{ticker}'] = df[f'Close_{ticker}'].rolling(window = 7).mean()
    df[f'Volatility_15_{ticker}'] = df[f'Daily_Return_{ticker}'].rolling(window = 15).std()
    df[f'Volatility_30_{ticker}'] = df[f'Daily_Return_{ticker}'].rolling(window = 30).std()
print(df.columns.tolist())
print(df.head(10))
df.to_csv('stock_data_clean.csv', index=False)
print("File saved successfully")
print(df.shape)
engine = create_engine("postgresql+psycopg2://postgres:newpass123@localhost:5432/stockmarket")

df.to_sql("stock_prices", engine, if_exists="replace", index=False)

print("Data loaded successfully!")

# df['RollingAvg_AAPL'] = df['Close_AAPL'].rolling(window = 7).mean()
# print(df[['Date', 'Close_AAPL', 'RollingAvg_AAPL']].head(10))


