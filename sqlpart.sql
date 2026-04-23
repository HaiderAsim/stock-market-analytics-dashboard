SELECT * FROM stock_prices LIMIT 5 ;
SELECT 
	AVG("Close_AAPL") AS avg_appl,
	AVG("Close_AMZN") AS avg_amznl,
	AVG("Close_GOOGL") AS avg_googl,
	AVG("Close_MSFT") AS avg_msft,
	AVG("Close_TSLA") AS avg_tsla
FROM stock_prices;	

SELECT 
	"Date", 
	"Daily_Return_AAPL" AS daily_return_aapl,
	"Daily_Return_AMZN" AS daily_return_amzn,
	"Daily_Return_GOOGL" AS daily_return_googl,
	"Daily_Return_MSFT" AS daily_return_msft,
	"Daily_Return_TSLA" AS daily_return_tsla
FROM stock_prices
WHERE
	"Daily_Return_AAPL" = (SELECT MAX("Daily_Return_AAPL") FROM stock_prices)
	OR "Daily_Return_AMZN" = (SELECT MAX("Daily_Return_AMZN") FROM stock_prices)
	OR "Daily_Return_GOOGL" = (SELECT MAX("Daily_Return_GOOGL") FROM stock_prices)
	OR "Daily_Return_MSFT" = (SELECT MAX("Daily_Return_MSFT") FROM stock_prices)
	OR "Daily_Return_TSLA" = (SELECT MAX("Daily_Return_TSLA") FROM stock_prices);

SELECT 
	"Date",
	"Daily_Return_AAPL",
	CASE 
		WHEN "Daily_Return_AAPL" > 1 THEN 'Good Day.'
		WHEN "Daily_Return_AAPL" < -1 THEN 'Bad Day.'
		ELSE 'Neutral'
	END AS appl_performance,

	"Daily_Return_AMZN",
	CASE
		WHEN "Daily_Return_AMZN" > 1 THEN 'Good Day.'
		WHEN "Daily_Return_AMZN" < -1 THEN 'Bad Day.'
		ELSE 'Neutral'
	END AS amzn_performance,

	"Daily_Return_GOOGL",
	CASE
		WHEN "Daily_Return_GOOGL" > 1 THEN 'Good Day.'
		WHEN "Daily_Return_GOOGL" < -1 THEN 'Bad Day.'
		ELSE 'Neutral'
	END AS googl_performance,

	"Daily_Return_MSFT",
	CASE
		WHEN "Daily_Return_MSFT" > 1 THEN 'Good Day.'
		WHEN "Daily_Return_MSFT" < -1 THEN 'Bad Day.'
		ELSE 'Neutral'
	END AS msft_performance,

	"Daily_Return_TSLA",
	CASE
		WHEN "Daily_Return_TSLA" > 1 THEN 'Good Day.'
		WHEN "Daily_Return_TSLA" < -1 THEN 'Bad Day.'
		ELSE 'Neutral'
	END AS tsla_performance	
FROM stock_prices	
LIMIT 20;

SELECT 
    AVG("Volume_AAPL") AS avg_volume_aapl,
    AVG("Volume_AMZN") AS avg_volume_amzn,
    AVG("Volume_GOOGL") AS avg_volume_googl,
    AVG("Volume_MSFT") AS avg_volume_msft,
    AVG("Volume_TSLA") AS avg_volume_tsla
FROM stock_prices;

WITH avg_returns AS (
	SELECT  
		AVG("Daily_Return_AAPL") AS aapl,
        AVG("Daily_Return_AMZN") AS amzn,
        AVG("Daily_Return_GOOGL") AS googl,
        AVG("Daily_Return_MSFT") AS msft,
        AVG("Daily_Return_TSLA") AS tsla
	FROM stock_prices	
),
unpivoted AS (
	SELECT 'AAPL' AS stock, aapl AS avg_returns FROM avg_returns
	UNION ALL 
	SELECT 'AMZN', amzn FROM avg_returns 
	UNION ALL 
	SELECT 'GOOGL', googl FROM avg_returns
    UNION ALL
    SELECT 'MSFT', msft FROM avg_returns
    UNION ALL
    SELECT 'TSLA', tsla FROM avg_returns
)
SELECT 
	stock,
	ROUND(avg_returns :: numeric , 4) AS avg_daily_return,
	RANK() OVER (ORDER BY avg_returns DESC) AS rank
FROM unpivoted;	


WITH unpivoted AS (
    SELECT "Date", 'AAPL' AS stock, "Daily_Return_AAPL" AS daily_return FROM stock_prices
    UNION ALL
    SELECT "Date", 'AMZN', "Daily_Return_AMZN" FROM stock_prices
    UNION ALL
    SELECT "Date", 'GOOGL', "Daily_Return_GOOGL" FROM stock_prices
    UNION ALL
    SELECT "Date", 'MSFT', "Daily_Return_MSFT" FROM stock_prices
    UNION ALL
    SELECT "Date", 'TSLA', "Daily_Return_TSLA" FROM stock_prices
),
ranked AS (
    SELECT 
        "Date",
        stock,
        daily_return,
        ROW_NUMBER() OVER (
            PARTITION BY stock 
            ORDER BY daily_return DESC
        ) AS rank
    FROM unpivoted
)
SELECT *
FROM ranked
WHERE rank <= 3
ORDER BY stock, rank;