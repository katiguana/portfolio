# Online Retail Sales Analysis

## Project Overview

This project uses PostgreSQL to clean and analyze an online retail transaction dataset. The analysis examines overall sales performance, monthly trends, product performance, customer value, and returns. The goal is to turn raw transaction data into useful business insights.

## Tools

- PostgreSQL
- pgAdmin
- SQL

## Dataset
The original dataset contained 541,909 transaction rows. Its main fields included invoice number, product code, product description, quantity, invoice date, unit price, customer ID, and country.

The data quality assessment identified:

- 5,268 duplicate rows
- 1,454 rows with missing product descriptions
- 135,080 rows with missing customer IDs
- 9,288 cancelled transaction rows
- 1,336 negative-quantity rows not marked as cancellations
- 2,515 rows with a zero unit price

After duplicate removal, the cleaned table contained 536,641 rows, 4,372 customers, and 4,070 products. A `revenue` column was calculated as:

```sql
quantity * unit_price
```

Returns and cancellations were retained so the analysis could measure net sales and their business impact. Transactions with missing customer IDs were excluded only from customer-level analysis.

## Business Questions

The SQL analysis addressed the following questions:

1. What are the company's overall sales results?
2. How do revenue and order volume change by month?
3. Which products generate the most revenue?
4. Who are the highest-value customers?
5. What is the effect of returns and cancellations?

## Key Findings

### Overall Sales Performance

- Total net revenue: $9,726,006.95
- Net units sold: 5,162,502
- Total orders: 25,900
- Average order value: $375.52

### Monthly Sales Trends

Sales increased considerably toward the end of 2011. November 2011 was the strongest month, producing $1,456,145.80 in revenue from 3,462 orders and 737,182 units sold.

Revenue exceeded $1 million in September, October, and November 2011, which suggests strong seasonal demand before the holidays. December 2010 and December 2011 contain partial data and should not be directly compared with complete months. 

### Product Performance

`DOTCOM POSTAGE` generated the most revenue in the initial ranking, but it represents a service charge rather than merchandise. After excluding postage codes, the top merchandise products included:

| Product | Revenue | Units Sold | Orders |
|---|---:|---:|---:|
| REGENCY CAKESTAND 3 TIER | $164,459.49 | 13,007 | 2,169 |
| PARTY BUNTING | $98,243.88 | 18,010 | 1,706 |
| WHITE HANGING HEART T-LIGHT HOLDER | $97,659.94 | 35,006 | 2,235 |
| JUMBO BAG RED RETROSPOT | $92,175.79 | 47,260 | 2,135 |
| RABBIT NIGHT LIGHT | $66,661.63 | 30,631 | 1,009 |

The results show that the highest-revenue product was not the product with the greatest unit volume. Both price and sales volume contributed to product performance. 

### Highest-Value Customers

Customer 14646 generated the most net revenue at $279,489.02 and purchased the most units among the top customers. Customer 18102 ranked second with $256,438.49 in revenue and an average order value of $4,136.10.

Customer 12415 had the highest average order value among the top customers at $4,758.67, despite placing only 26 orders. In contrast, customer 14911 placed the most orders at 248 but had a llower average order value of $534.11. This shows that customer value came from both large purchases and frequent ordering.

### Returns and Cancellations

- Returned transaction lines: 10,587
- Invoices containing negative quantities: 5,172
- Returned units: 482,517
- Revenue reversed by returns: $893,979.73
- Return invoice percentage: 19.97%

Nearly one-fifth of invoices contained a negative-quantity transaction. The high return activity reduced net revenue and indicates an opportunity to investigate the products and customers associated with cancellations.

## Business Recommendations

- Prepare inventory and marketing campaigns for the strong September-to-November sales period.
- Maintain reliable stock levels for high-revenue and high-volume products. 
- Develop retention strategies for high-value customers while recognizing the difference between frequent buyers and customers who place larger orders.
- Investigate products with high return volume to identify possible quality, fulfillment, or product-description issues.
- Keep postage and other service charges separate from merchandise rankings so product performance is not overstated.

## Conclusion

The analysis found that sales were strongest near the end of 2011 and that a relatively small group of products and customers generated substantial revenue. It also showed that returns had a meaningful effect on overall performance. These findings can support inventory planning, customer retention, and return-reduction efforts.


