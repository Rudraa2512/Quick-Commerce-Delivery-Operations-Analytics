# Quick Commerce Delivery & Operations Analytics

**MySQL · Power BI · Power Query · DAX**

## Project Overview

An end-to-end business analytics project for a quick-commerce platform, covering sales, delivery efficiency, customer experience and inventory management. The project combines SQL-based analysis, data-quality validation and an interactive four-page Power BI dashboard to identify operational gaps and support business decisions.

[View Dashboard PDF](screenshots/dashboard_overview.pdf) | [SQL Analysis](sql/quick_commerce_analysis.sql) | [Dashboard Files](dashboard/)

## Key Performance Indicators

| Business Area | Metric | Result |
|---|---|---:|
| Sales | Total orders | 1,061 |
| Sales | Total order sales | ₹23.63 lakh |
| Sales | Average order value | ₹2,227.43 |
| Delivery | Average delivery time | 19.32 min |
| Delivery | Recorded on-time rate | 69.84% |
| Delivery | Strict on-time rate | 37.23% |
| Customers | Purchasing customers | 885 |
| Customers | Repeat purchase rate | 17.97% |
| Customers | Average rating | 3.38/5 |
| Customers | Customer satisfaction (CSAT) | 52.12% |
| Inventory | Inventory records | 75,172 |
| Inventory | Damage-to-receipt ratio | 54.41% |
| Inventory | Damage anomaly rate | 38.92% |

## Dashboard Pages

| Page | Analysis |
|---|---|
| **Executive Overview** | Sales trends, order KPIs, customer segments and ratings |
| **Delivery & Operations** | Hourly demand, on-time performance, delivery distance and delays |
| **Customer Experience** | Repeat purchasing, customer sentiment and negative feedback |
| **Inventory Intelligence** | Stock trends, damage by category and shelf life, product anomalies |

[View dashboard previews](screenshots/)

## Key Findings & Recommendations

| Finding | Recommended Action |
|---|---|
| Recorded and strict on-time rates differ by **32.61 percentage points**; 346 orders labelled on time arrived after the promised timestamp. | Review delivery SLA definitions and monitor both rates. |
| Negative feedback rises from **28.34% to 38.78%** for on-time versus significantly delayed orders. | Investigate severe delays and test proactive customer updates. |
| Only **159 of 885** purchasing customers placed multiple orders. | Test second-order incentives and track repeat purchases by cohort. |
| Household Care has a **68.22%** damage-to-receipt ratio. Three products exceed 100%. | Investigate stock reconciliation, handling and damage reporting. |
| Products with a 1–7 day shelf life have a **59.59%** damage-to-receipt ratio, compared with 52.42% for products above 90 days. | Review stock rotation and collect expiry and stock-balance data. |

## Technical Implementation

- **MySQL:** JOINs, CTEs, window functions, aggregations, conditional logic and revenue reconciliation.
- **Power Query:** Data cleaning, timestamp conversion, derived features, inventory flags and removal of direct customer identifiers.
- **Data Modelling:** Seven source tables, a Calendar table and eight relationships.
- **DAX:** 27 measures for sales, delivery performance, customer behaviour and inventory KPIs.
- **Power BI:** Four interactive report pages, slicers, KPI cards and navigation.

## Dataset & Limitations

The model includes orders, order items, customers, products, delivery performance, customer feedback and inventory. It contains 2,500 customer master records and 268 products.

The [reference project](https://github.com/kunaltopare01/blinkit-orders-analytics-dashboard) reports 5,000 orders, while this implementation contains 1,061. The exact reason for the difference remains unverified. All KPIs above reflect the locally analysed data.

Order-item values do not reconcile with order totals, so product revenue is excluded. The damage-to-receipt ratio is not a verified wastage rate because stock balances and expiry data are unavailable. Repeat purchasing is measured within the observed period, not as lifetime retention. This is a portfolio analysis, not verified internal Blinkit data.

## How to Run

1. Download or clone the repository.
2. Import authorised source data into MySQL 8+ using the `quick_commerce` database.
3. Run the [SQL analysis](sql/quick_commerce_analysis.sql).
4. Open the Power BI report in the `dashboard/` folder and configure local database credentials if refreshing the data.

## Acknowledgements & Author

Dataset and project reference: [Kunal Topare — Blinkit Orders Analytics Dashboard](https://github.com/kunaltopare01/blinkit-orders-analytics-dashboard).

**Rudraa Dadhich** · [GitHub](https://github.com/Rudraa2512)
