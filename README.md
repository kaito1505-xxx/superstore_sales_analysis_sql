# Sales Analysis with SQL

## Project Overview

This project explores a retail sales dataset using PostgreSQL.

The goal was to answer business questions about sales performance, profitability, customers, products, discounts and regional performance.

---

## Dataset

- Source: Superstore Sales Dataset
- Records: 9,994
- Database: PostgreSQL

---

## Technologies

- PostgreSQL
- SQL
- Python
- Pandas
- Matplotlib
- Seaborn
- Excel

---

## Business Questions

The analysis answers the following questions:

- Which product categories generate the highest revenue and profit?
- Which customers contribute the most profit?
- Which products are the most profitable?
- Which products generate losses?
- Which states perform best and worst?
- Which customer segment generates the highest profit?
- How do discounts affect profitability?
- Which product subcategories perform best?

---

## SQL Skills Demonstrated

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- HAVING
- Aggregate Functions
- Aliases
- Filtering
- Sorting
- Data Import (COPY)
- Business Data Exploration

---

## Key Findings

### Overall Performance

- Profit margin is approximately **12.5%**.
- Technology generates the highest sales and profit.

### Customers

- Profit depends more on product value than on the number of orders.
- Some customers generate significantly higher profit with relatively few purchases.

### Products

- Technology contains the most profitable products.
- Several products consistently generate losses.
- Profitability depends on individual products rather than only product categories.

### Discounts

- Discounts above **40%** are frequently associated with negative profit.
- Higher discounts were generally associated with lower profitability, although other factors also influence profit.

### Regions

- California and New York are the most profitable states.
- Texas and Ohio generate the largest losses.

### Customer Segments

- Consumer is the largest and most profitable customer segment.

---

## Project Structure

```text
sales_analysis/
│
├── data/
│   └── superstore.csv
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_import_data.sql
│   └── 03_analysis.sql
│
├── results/
│   └── analysis_results.xlsx
│
├── charts/
│
├── visualization
│   └── sales_analysis.ipynb   
│
└── README.md
```
---

## Visualizations

### Profit by Customer Segment

![Profit by Customer Segment](charts/profit_segment.png)

Consumer generated the highest total profit.

---

### Discount Impact on Profit

![Discount Impact](charts/profit_discount.png)

Higher discounts were often associated with lower profitability.

---

### Top Profitable Products

![Top Products](charts/top_products.png)

Several technology products generated exceptionally high profits.

---

### Profit by State

![Profit by State](charts/profit_states.png)

California and New York contributed the highest profit.

---

Created by **kaito1505**# superstore_sales_analysis_sql
