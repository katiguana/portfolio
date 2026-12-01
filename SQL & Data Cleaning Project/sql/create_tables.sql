/*
	Create customer table
*/
CREATE TABLE customers (
	customer_id INTEGER PRIMARY KEY
);
-- insert customer id into table
INSERT INTO customers (customer_id)
SELECT DISTINCT customer_id FROM clean_retail_transactions
WHERE customer_id IS NOT NULL;
-- count how many customers
SELECT COUNT(*) AS total_customers
FROM customers;

/*
	Create products table
*/
CREATE TABLE products (
	stock_code TEXT PRIMARY KEY,
	description TEXT
);

/*
	Find most frequent, non-null description for each stock code.
*/
-- count how often description appears for each product
WITH descr_counts AS (
	SELECT
		stock_code,
		description,
		COUNT(*) AS usage_count,
		MAX(invoice_date) AS most_recent_use
	FROM clean_retail_transactions
	WHERE description IS NOT NULL
	GROUP BY stock_code, description
),
-- choose most-used description by stock code
ranked_descr AS (
	SELECT 
		stock_code,
		description,
		usage_count,
		most_recent_use,
		ROW_NUMBER() OVER (
			PARTITION BY stock_code
			ORDER BY usage_count DESC, most_recent_use DESC
		) AS description_rank
	FROM descr_counts
)
SELECT
	stock_code,
	description,
	usage_count
FROM ranked_descr
WHERE description_rank = 1 -- choose most-used description
ORDER BY stock_code;

/*
	Find products that never have a description
*/
SELECT
	stock_code,
	COUNT(*) as record_count
FROM clean_retail_transactions
GROUP BY stock_code
HAVING COUNT(description) = 0
ORDER BY record_count DESC;

/*
	Fill out products table
*/
-- count how often description appears for each product
WITH descr_counts AS (
	SELECT
		stock_code,
		description,
		COUNT(*) AS usage_count,
		MAX(invoice_date) AS most_recent_use
	FROM clean_retail_transactions
	WHERE description IS NOT NULL
	GROUP BY stock_code, description
),
-- choose most-used description by stock code
ranked_descr AS (
	SELECT 
		stock_code,
		description,
		usage_count,
		most_recent_use,
		ROW_NUMBER() OVER (
			PARTITION BY stock_code
			ORDER BY usage_count DESC, most_recent_use DESC
		) AS description_rank
	FROM descr_counts
),
-- get unique stock codes
all_products AS (
	SELECT DISTINCT stock_code
	FROM clean_retail_transactions
)
INSERT INTO products (
	stock_code,
	description
)
SELECT 
	p.stock_code,
	r.description
FROM all_products AS p
-- combine every product with best-ranked description
LEFT JOIN ranked_descr AS r
	ON p.stock_code = r.stock_code
	AND r.description_rank = 1;

/*
	Verify products table
*/
SELECT 
	COUNT(*) AS total_products,
	COUNT(*) FILTER (
		WHERE description IS NULL
	) AS products_wo_description,
	(
		SELECT COUNT(DISTINCT stock_code)
		FROM clean_retail_transactions
	) AS unique_stock_codes
FROM products;


