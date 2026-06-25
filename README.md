# AtliQ Mart Supply Chain Analytics
### Service Level Performance Dashboard | Python · SQL · Power BI

---

## Table of Contents
1. [Business Problem](#business-problem)
2. [Project Objective](#project-objective)
3. [Dataset Description](#dataset-description)
4. [Tools Used](#tools-used)
5. [Data Model](#data-model)
6. [Key Metrics](#key-metrics)
7. [Summary of Findings](#summary-of-findings)
8. [Key Recommendations](#key-recommendations)
9. [Dashboard Overview](#dashboard-overview)
10. [Project Structure](#project-structure)

## Business Problem

AtliQ Mart is a growing FMCG manufacturer headquartered in Gujarat, India, currently operational in three cities — Surat, Ahmedabad, and Vadodara. The company is planning to expand to other metro and Tier 1 cities in the next two years.

However, AtliQ Mart is facing a critical challenge — several key customers have not renewed their annual contracts, reportedly due to ongoing service issues. It is suspected that essential products were either not delivered on time or not delivered in full over a sustained period, leading to poor customer service experiences.

Management has requested the Supply Chain Analytics team to track On Time (OT%), In Full (IF%), and 
On Time In Full (OTIF%) delivery performance against customer-specific targets on a daily basis — so that issues can be identified and addressed swiftly before the planned city expansion.

---

## Project Objective

- Calculate and track key supply chain service level metrics (OT%, IF%, OTIF%, LIFR%, VOFR%) across 
  customers, cities, and products.
- Compare actual delivery performance against customer-specific targets.
- Identify customers and cities with the largest performance gaps.
- Uncover operational patterns in delivery delays and quantity shortfalls.
- Build an interactive Power BI dashboard enabling daily monitoring and swift response.

---

## Dataset Description

The dataset contains supply chain transaction data from March 2022 to August 2022 across 6 tables:

| Table | Description | Rows |
|-------|-------------|------|
| fact_orders_aggregate | Order-level OT, IF, OTIF flags | 31,729 |
| fact_order_lines | Product-line level order details | 57,096 |
| dim_customers | Customer name, ID, and city | 35 |
| dim_products | Product name, ID, and category | - |
| dim_date | Date dimension with month and week | - |
| dim_targets_orders | Customer-specific OT, IF, OTIF targets | 35 |

**Data Model: Star Schema**
dim_customers ──────────────────────────────┐

dim_date ──────────→ fact_orders_aggregate  │

dim_targets_orders ─────────────────────────┤

dim_products ──────→ fact_order_lines ──────┘

---

## Tools Used

| Tool | Purpose |
|------|---------|
| Python (Pandas) | Data cleaning and EDA |
| SQL Server | Business analysis queries |
| Power BI | Interactive dashboard |
| VS Code | Development environment |
| GitHub | Version control |

---

## Key Metrics

| Metric | Definition | Source Table |
|--------|------------|--------------|
| OT% | % orders delivered on or before agreed date | fact_orders_aggregate & fact_order_lines |
| IF% | % orders delivered in complete quantity | fact_orders_aggregate & fact_order_lines |
| OTIF% | % orders delivered both on time and in full | fact_orders_aggregate & fact_order_lines |
| LIFR% | % order lines delivered in full quantity | fact_order_lines |
| VOFR% | % of total ordered volume actually delivered | fact_order_lines |
| OT Target | Customer-specific on time delivery target | dim_targets_orders |
| IF Target | Customer-specific in full delivery target | dim_targets_orders |
| OTIF Target | Customer-specific OTIF target | dim_targets_orders |

---

## Summary of Findings

### Overall Performance

AtliQ Mart's delivery performance is significantly below target across all three key service level metrics:

| Metric | Actual | Target | Gap |
|--------|--------|--------|-----|
| OT% | ~59% | ~86% | **-27.05%** |
| IF% | ~53% | ~77% | **-23.73%** |
| OTIF% | ~29% | ~66% | **-36.89%** |

The OTIF gap of nearly 37 percentage points is particularly concerning — meaning only 29% of orders 
are being delivered both on time and in full, against a target of 66%. This represents a fundamental 
service delivery failure affecting all customers across all three cities.

LIFR% across all products is approximately 65-67%, and VOFR% is 96-97% — indicating that while most 
product volume is being delivered, a significant proportion of individual order lines are being 
fulfilled incompletely.

---

### City Level Insights

All three cities show equally poor OT, IF, and OTIF performance — suggesting this is a systemic 
operational issue rather than a city-specific one. Order volumes are fairly evenly distributed across 
Surat, Ahmedabad, and Vadodara.

---

### Customer Level Insights

**Order Volume:**

The highest volume customers are:
- Lotus Mart — 2,550 orders
- Acclaimed Stores — 2,510 orders
- Vijay Stores, Rel Fresh, Coolblue, and Propel Mart 
  — approximately 2,400 to 2,500 orders each

The lowest volume customers are Vivek Stores (1,633 orders) and Elite Mart (1,637 orders).

These high-volume customers are the most strategically important to AtliQ Mart and are also the ones 
most at risk of contract non-renewal.

**OTIF Gap by City:**

*Ahmedabad:* Sorefoz Mart, Lotus Mart, Acclaimed Stores, and Coolblue all show OTIF gaps exceeding 40%.

*Vadodara:* Vijay Stores, Lotus Mart, Coolblue, Acclaimed Stores, and Elite Mart show the highest gaps exceeding 40%.

*Surat:* Info Stores, Acclaimed Stores, and Lotus Mart show gaps greater than 35%.

**OT% Gap (>45%):**

- Ahmedabad: Coolblue, Lotus Mart, Acclaimed Stores
- Vadodara: Coolblue, Lotus Mart, Acclaimed Stores
- Surat: Lotus Mart, Acclaimed Stores

**IF% Gap (>45%):**

- Ahmedabad: Lotus Mart, Sorefoz Mart
- Surat: Acclaimed Stores, Info Stores
- Vadodara: Vijay Stores, Coolblue, Elite Mart

**Delivery Delays (Avg Days Overdue):**

Among the highest-volume customers, delivery delays are consistent and significant:

| City | Customer | Avg Days Overdue |
|------|----------|-----------------|
| Surat | Lotus Mart | 1.30 days |
| Ahmedabad | Lotus Mart | 1.29 days |
| Ahmedabad | Coolblue | 1.28 days |
| Ahmedabad | Acclaimed Stores | 1.27 days |
| Vadodara | Acclaimed Stores | 1.27 days |
| Vadodara | Coolblue | 1.27 days |
| Vadodara | Lotus Mart | 1.26 days |
| Surat | Acclaimed Stores | 1.22 days |

**Quantity Shortfall (Avg Units Short per Delivery):**

| City | Customer | Avg Shortfall (units) |
|------|----------|----------------------|
| Vadodara | Coolblue | 16.85 |
| Surat | Info Stores | 16.82 |
| Surat | Acclaimed Stores | 16.77 |
| Vadodara | Vijay Stores | 16.57 |
| Vadodara | Elite Mart | 16.56 |
| Ahmedabad | Sorefoz Mart | 16.48 |
| Ahmedabad | Lotus Mart | 15.93 |

**Critical Finding — Declining Order Volumes:**

A particularly alarming trend is the consistent decline in order volumes among key customers toward August 2022 — the most recent month in the dataset:

| Customer | Peak Orders | August Orders | Decline |
|----------|-------------|---------------|---------|
| Lotus Mart | 605 (May) | 577 | -28 orders |
| Acclaimed Stores | 606 (Jul & Mar) | 553 | -53 orders |
| Vijay Stores | 425 (Mar) | 403 | -22 orders |
| Rel Fresh | 429 (Jul) | 390 | -39 orders |
| Coolblue | 412 (May) | 393 | -19 orders |
| Propel Mart | 414 (May) | 393 | -21 orders |

This declining order trend among the highest-volume customers — who also face the worst delivery 
performance — directly validates the business problem stated in the brief. These customers are likely reducing their dependence on AtliQ Mart in response to sustained service failures, and are at high risk of contract non-renewal.

---

### Product Level Insights

- The dairy category accounts for 59.28% of all orders — the dominant product category by volume.
- The top ordered products are Butter, Ghee, and Milk.
- LIFR% is consistently between 65-67% across all products — indicating that roughly 1 in 3 order     lines is not fulfilled completely.
- VOFR% is 96-97% across all products — the volume shortfall per line is relatively small when it 
  does occur.
- The highest average quantity shortfalls are in dairy products — Milk, Curd, and Butter — with 
  an average of approximately 13 units short per delivery.
- Average days overdue across all products is 0.40 to 0.45 days.

The combination of high dairy order volume and high dairy shortfall rates suggests that dairy supply capacity or forecasting accuracy may be a root cause of the overall IF% underperformance.

---

## Key Recommendations

Based on the analysis, the following actions are recommended before AtliQ Mart proceeds with city expansion:

1. **Prioritise key account recovery immediately.**
   Lotus Mart and Acclaimed Stores appear in the worst performers list across every city and every metric. Their declining order volumes suggest active disengagement. Dedicated account reviews with these customers should be conducted before the expansion.

2. **Investigate dairy supply chain capacity.**
   Dairy products (Milk, Curd, Butter) show the highest quantity shortfalls and account for nearly 60% of all orders. Resolving the dairy supply gap would have the greatest impact on overall IF% improvement.

3. **Address systematic on-time delivery failures.**
   The OT% gap of 27 percentage points is consistent across all cities and customers — suggesting a systemic logistics or dispatch issue rather than isolated incidents. A review of the dispatch process, carrier performance, and agreed delivery timelines is recommended.

4. **Do not proceed with city expansion until OTIF% reaches at least 50%.**
   Expanding to new cities while the current OTIF% sits at 29% (against a 66% target) would replicate 
   the same service failures in new markets, risking reputation damage at a larger scale.

5. **Implement weekly OTIF monitoring.**
   The current gap between actual and target performance suggests that issues are not being caught and resolved quickly enough. Weekly tracking (rather than only monthly reviews) would enable faster response.

---

## Dashboard Overview

The Power BI dashboard consists of 6 pages:

| Page | Title | Content |
|------|-------|---------|
| 1 | Business Performance | KPI cards, Orders distribution by city, customer, product, month. |
| 2 | Service Level Overview | KPI Cards, Daily OT, IF, and ORIF Performance |
| 3 | City Level Performance | OT, IF, OTIF vs target by city |
| 4 | Customer Service Level Matrix | Heatmap matrix with conditional formatting |
| 5 | Customer Level Performance | Avg days overdue and qty shortfall by customer |
| 6 | Product Level Performance | LIFR%, VOFR%, Avg days overdue and qty shortfall per product |

### Page 1 — Business Performance
![Business Performance](dashboard_screenshots/page01_business_performance.png)

### Page 2 — Service Level Overview
![Service Level Overview](dashboard_screenshots/page02_service_level_overview.png)

### Page 3 — City Level Performance
![City Level Performance](dashboard_screenshots/page03_city_level_performance.png)

### Page 4 — Customer Service Level Matrix
![Customer Service Level Matrix](dashboard_screenshots/page04_customer_service_level_matrix.png)

### Page 5 — Customer Level Performance
![Customer Level Performance](dashboard_screenshots/page05_customer_level_performance.png)

### Page 6 — Product Level Performance
![Product Level Performance](dashboard_screenshots/page06_product_level_performance.png)

---

## Project Structure
atliq-mart-supply-chain-analytics/

├── data/ raw_data

│   ├── dim_customers.xlsx

│   ├── dim_date.xlsx

│   ├── dim_products.xlsx

│   ├── dim_targets_orders.xlsx

│   ├── fact_order_lines.xlsx

│   ├── fact_orders_aggregate.xlsx

│   └── cleaned data/

│       └── (cleaned versions of above files)

├── notebooks/

│   └── 01_eda_supply_chain_analytics.ipynb

├── SQL/

│   ├── 01_overall_kpis.sql

│   └── 02_customer_analysis.sql

│   ├── 03_product_analysis.sql

│   └── 04_metrics_discussed.sql

├── dashboard_screenshots/

│   ├── page01_business_performance.png

│   ├── page02_service_level_overview.png

│   ├── page03_city_level_performance.png

│   ├── page04_customer_service_level_matrix.png

│   ├── page05_customer_level_performance.png

│   └── page06_product_level_performance.png

├── atliq_mart_dashboard.pbix

└── README.md

---

*Dataset source: Codebasics Resume Project Challenge*
*Tools: Python · SQL Server · Power BI · VS Code*