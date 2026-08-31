# E-Commerce Sales & Customer Analytics

## 📌 Project Overview

This project analyzes e-commerce sales, customer, product, regional, and profitability data using SQL.

The goal is to transform transactional data into meaningful business insights that can support decisions around product performance, customer behavior, regional sales, and profitability.

---

## 🎯 Business Objectives

- Identify top-performing products and categories
- Analyze monthly sales trends
- Compare regional performance
- Identify high-value customers
- Analyze order status distribution
- Calculate revenue, cost, profit, and profit margin
- Identify the most profitable products and categories

---

## 🛠️ Tools & Technologies

- MySQL
- SQL
- VS Code
- GitHub
- Power BI *(dashboard phase)*

---

## 🗂️ Database Structure

The project uses a relational database containing:

- `regions`
- `customers`
- `products`
- `orders`
- `order_items`

### Relationship

regions → customers → orders → order_items → products

---

## 📊 Key Results

Based on completed orders:

| KPI | Result |
|---|---:|
| Completed Orders | 450 |
| Customers with Completed Orders | 90 |
| Total Revenue | ₹2,14,79,661.78 |
| Total Cost | ₹1,63,41,039.67 |
| Total Profit | ₹51,38,622.11 |
| Profit Margin | 23.92% |

---

## 🔍 Key Insights

### Category Performance

- Electronics generated the highest revenue.
- Electronics also generated the highest absolute profit.
- Accessories had the highest profit margin at 38.33%.
- Lifestyle generated a strong 33.48% profit margin.

### Product Performance

Electronics Product 26 was the highest-profit product with approximately ₹4.84 lakh in simulated profit.

### Regional Performance

The North region generated the highest revenue among the analyzed regions.

### Customer Analysis

The analysis identified the highest-revenue customers and customer order-frequency patterns.

---

## 💰 Profitability Methodology

Product cost was not available in the original dataset.

For analytical purposes, simulated cost assumptions were introduced:

| Category | Assumed Cost % |
|---|---:|
| Electronics | 78% |
| Home Appliances | 75% |
| Lifestyle | 65% |
| Office | 70% |
| Accessories | 60% |

Profit was calculated as:

Profit = Revenue - Cost

Profit Margin = Profit / Revenue × 100

> **Note:** These cost percentages are simulated assumptions for portfolio analysis and do not represent actual company financial data.

---

## 🧹 Data Validation

The project includes SQL checks for:

- Table row counts
- NULL values
- Duplicate records
- Invalid prices
- Invalid quantities
- Order status distribution
- Order date range
- Missing product cost values

---

## 📁 Project Structure

```text
ecommerce-sales-analytics/
│
├── README.md
│
├── sql/
│   ├── 01_database_schema.sql
│   ├── 02_data_validation.sql
│   ├── 03_business_kpis.sql
│   ├── 04_sales_analysis.sql
│   ├── 05_customer_analysis.sql
│   └── 06_profitability_analysis.sql
│
├── data/
│
├── screenshots/
│
└── dashboard/