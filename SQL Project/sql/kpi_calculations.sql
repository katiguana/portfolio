/*
	Verify cleaned retail table
*/
SELECT 
	COUNT(*) AS total_rows,
	COUNT(DISTINCT customer_id) AS unique_customers,
	COUNT(DISTINCT stock_code) AS unique_products
FROM clean_retail_transactions;

/*
	Calculate revenue by product
*/
SELECT
	stock_code,
	description,
	SUM(line_total) AS product_revenue
FROM clean_retail_transactions
GROUP BY stock_code, description
ORDER BY product_revenue DESC;

/*
	Calculate overall sales KPIs
*/
SELECT
	ROUND(SUM(revenue), 2) AS total_revenue,
	SUM(quantity) AS total_units_sold,
	COUNT(DISTINCT invoice_no) AS total_orders,
	ROUND(
		SUM(revenue) / COUNT(DISTINCT invoice_no),
		2
	) AS average_order_value
FROM clean_retail_transactions;

/*
	Monthly revenue trend
*/
SELECT
	DATE_TRUNC('month', invoice_date) AS sales_month,
	ROUND(SUM(revenue), 2) AS monthly_revenue,
	SUM(quantity) AS units_sold,
	COUNT(DISTINCT invoice_no) AS total_orders
FROM clean_retail_transactions
GROUP BY DATE_TRUNC('month', invoice_date)
ORDER BY sales_month;

/*
	Top 10 products by revenue
*/
SELECT
	stock_code,
	description,
	ROUND(SUM(revenue), 2) AS total_revenue,
	SUM(quantity) AS units_sold,
	COUNT(DISTINCT invoice_no) AS order_count
FROM clean_retail_transactions
WHERE description IS NOT NULL
-- exclude service charges to find only products
	AND stock_code NOT IN ('DOT', 'POST')
GROUP BY stock_code, description
HAVING SUM(revenue) > 0
ORDER BY total_revenue DESC
LIMIT 10;

/*
	Sales by country
*/
SELECT
	country,
	ROUND(SUM(revenue), 2) AS total_revenue,
	SUM(quantity) AS units_sold,
	COUNT(DISTINCT invoice_no) AS total_orders,
	COUNT(DISTINCT customer_id) AS unique_customers,
	ROUND(
		SUM(revenue) / NULLIF(COUNT(DISTINCT invoice_no), 0),
		2
	) AS average_order_value
FROM clean_retail_transactions
GROUP BY country
HAVING SUM(revenue) > 0
ORDER BY total_revenue DESC;

/*
	Identify 10 highest value customers
*/
SELECT
	customer_id,
	ROUND(SUM(revenue), 2) AS total_revenue,
	COUNT(DISTINCT invoice_no) AS total_orders,
	SUM(quantity) AS units_purchased,
	ROUND(
		SUM(revenue) / NULLIF(COUNT(DISTINCT invoice_no), 0),
		2
	) AS average_order_value
FROM clean_retail_transactions
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING SUM(revenue) > 0
ORDER BY total_revenue DESC
LIMIT 10;

/*
	Returns and cancellations
*/
SELECT
	COUNT(*) FILTER (WHERE quantity < 0) AS returned_line_items,
	COUNT(DISTINCT invoice_no)
		FILTER (WHERE quantity < 0) AS return_invoices,
	ABS(SUM(quantity)
		FILTER (WHERE quantity < 0)
	) AS returned_units,
	ROUND(
		ABS(SUM(revenue) FILTER (WHERE quantity < 0)),
		2
	) AS returned_revenue,
	ROUND(
		100.0 * COUNT(DISTINCT invoice_no) FILTER (WHERE quantity < 0)
		/ NULLIF(COUNT(DISTINCT invoice_no), 0),
		2
	) AS return_invoice_percentage
FROM clean_retail_transactions;







	