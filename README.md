# Retail Sales SQL Analysis

A compact portfolio project demonstrating how SQL can be used to turn retail transaction data into business insights.

## Project Objective

The goal of this project is to analyze retail sales performance and answer practical business questions around revenue, profitability, customers, products, discounts, and regional performance.

## Tools

- PostgreSQL
- SQL
- CSV
- Git & GitHub

## Dataset

The project uses a synthetic retail dataset with **180 transactions** across multiple products, categories, customers, and regions.

Columns include:

`order_id` · `order_date` · `customer_id` · `region` · `category` · `product` · `quantity` · `unit_price` · `discount_pct` · `sales` · `cost` · `profit`

> The dataset is synthetic and was created specifically for portfolio demonstration.

## Business Questions

1. What are total revenue, profit, order count, and average order value?
2. Which regions generate the most revenue?
3. Which categories perform best?
4. What are the top five products by revenue?
5. Who are the highest-value customers?
6. How does revenue change month by month?
7. Which regions have the highest average order value?
8. How do discounts affect revenue and profit?
9. Which products rank highest within each category?
10. How can customers be segmented by spend?
11. What is month-over-month revenue growth?
12. Which products are underperforming by profit?

## Key Findings

From this dataset:

- Total revenue: **$30,125.14**
- Total profit: **$9,312.24**
- Average order value: **$167.36**
- Highest-revenue product: **27-inch Monitor** with **$10,768.51**
- Best-performing region: **South** with **$9,551.58** in revenue
- Best-performing category: **Electronics** with **$14,830.34** in revenue
- Highest-value customer: **CUST-008** with **$2,520.45** in purchases
- Strongest sales month: **2026-06** with **$7,904.10** in revenue

## Repository Structure

```text
retail-sales-sql-analysis/
├── README.md
├── data/
│   └── retail_sales.csv
└── sql/
    ├── create_table.sql
    ├── data_quality_checks.sql
    └── analysis.sql
```

## How to Run

1. Create a PostgreSQL database.
2. Run `sql/create_table.sql`.
3. Import `data/retail_sales.csv` into the `retail_sales` table.
4. Run `sql/data_quality_checks.sql`.
5. Run `sql/analysis.sql`.

## Skills Demonstrated

`SQL` · `PostgreSQL` · `CTEs` · `Window Functions` · `Aggregations` · `CASE Statements` · `Data Quality Checks` · `Customer Segmentation` · `Business Analysis`

## Next Improvement

The next version of this project can add a Power BI dashboard using the same dataset to visualize KPIs, monthly revenue, regional performance, and product performance.

---

### Data → Insight → Decision
