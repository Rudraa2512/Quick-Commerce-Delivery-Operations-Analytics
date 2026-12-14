Quick Commerce Delivery & Operations Analytics
MySQL | Power BI | Power Query | DAX | Business Analytics
An end-to-end business intelligence portfolio project investigating sales, delivery reliability, customer experience and inventory anomalies for a quick-commerce platform.
Order sales	Orders	Purchasing customers	Inventory records
₹23.63 lakh	1,061	885	75,172
> **Key finding:** The recorded on-time delivery rate was 69.84%, whereas only 37.23% of orders met their promised delivery timestamp. The 32.61 percentage-point difference demonstrates why operational KPI definitions must be validated before they are used for decisions.
📊 Dashboard Preview
The report comprises four interactive pages, with KPI cards, date and category/segment filters where relevant, tooltips and page navigation.
View full dashboard PDF
Executive Overview
The Executive Overview is included in the full dashboard PDF. The executive screenshot can be embedded after its repository filename is confirmed.
Delivery & Operations
![Delivery & Operations](screenshots/delivery_operations.png)
Customer Experience
![Customer Experience](screenshots/customer_experience.png)
Inventory Intelligence
![Inventory Intelligence](screenshots/inventory_intelligence.png)
📌 Project Overview
Quick-commerce businesses must balance sales growth, reliable deliveries, customer satisfaction and inventory availability. This project builds a reporting workflow to investigate those operational priorities using a practice dataset, from relational SQL analysis and data-quality checks to an interactive Power BI report.
The analysis focuses on the records imported into the local `quick_commerce` database. The source is not verified as actual Blinkit business data; this is an independent educational portfolio project, not an official company dashboard.
🎯 Objectives and Business Questions
Sales: How much order value was recorded, what is the average order value, and how do sales vary over time and across customer segments?
Delivery: How do recorded delivery statuses compare with actual versus promised timestamps? When are orders placed, and how does delivery duration vary by distance?
Customer experience: How does feedback differ by delivery status and feedback category? What proportion of purchasing customers placed more than one order?
Inventory: Which categories and shelf-life groups have higher damage-to-receipt ratios? Which products have aggregate damage exceeding recorded receipts?
Data reliability: Do transaction and item totals reconcile? Are identifiers unique, relationships valid and KPI definitions consistent?
🛠️ Tools & Technologies
Tool	Application
MySQL 8.0 / MySQL Workbench	Data validation, joins, aggregation, CTEs, window functions and business analysis
Power Query	Data types, text cleaning, derived columns, removal of unnecessary personal fields
Power BI Desktop	Relational model, interactive visuals, slicers and page navigation
DAX	27 core analytical measures, filter-context calculations and KPI development
GitHub	Documentation and portfolio presentation
🗃️ Dataset Information
Table	Rows	Purpose
`orders`	1,061	Order-level sales, delivery timestamps, statuses and customer identifiers
`order_items`	1,061	Recorded product line items, quantities and unit prices
`customers`	2,500	Customer master records and segment labels
`products`	268	Product catalogue, categories, prices and shelf life
`delivery_performance`	1,061	Delivery distances, timestamps, statuses and recorded delay reasons
`customer_feedback`	1,061	Ratings, sentiments and feedback categories
`inventory`	75,172	Product-date stock receipt and damage records
Total source rows	82,184	Across seven tables, not distinct transactions
The customer master contains 2,500 records; 885 distinct customers appear in the analysed orders. The Calendar table is generated in Power BI and is not an eighth source dataset.
See Dataset Information for data access and privacy guidance. The companion data dictionary describes the source fields and derived metrics.
📁 Project Structure
Intended repository layout (some filenames may still need to be added or aligned):
```text
Quick-Commerce-Delivery-Operations-Analytics/
├── README.md
├── data_dictionary.md
├── .gitignore
├── dashboard/
│   └── Quick_Commerce_Analytics.pbix
├── screenshots/
│   ├── dashboard_overview.pdf
│   ├── executive_overview.png
│   ├── delivery_operations.png
│   ├── customer_experience.png
│   └── inventory_intelligence.png
├── sql/
│   └── quick_commerce_analysis.sql
└── data/
    └── README.md
```
🔎 Data Preparation & Quality Validation
Check / transformation	Approach
Identifier integrity	Checked uniqueness of order and master identifiers and matching foreign identifiers
Timestamp validation	Checked order, promised and actual delivery timestamps and their sequence
Numerical validation	Examined invalid quantities, order values and stock records
Revenue reconciliation	Compared order totals against recorded quantity × unit price
Delivery metrics	Derived actual duration, promised duration, delay minutes and strict on-time status
Time features	Derived order hour, weekday, date and month
Product features	Grouped delivery distance and product shelf life into ordered categories
Inventory flags	Identified records with damage exceeding receipts and records with no stock received
Customer experience	Classified ratings into satisfied, neutral and dissatisfied groups
Privacy	Removed names, email addresses, phone numbers, street addresses and free-text feedback from the report model
🧮 SQL Analysis
The SQL workflow combines descriptive business analysis with validation of the underlying data:
Joins across orders, customers, delivery records, feedback, products and inventory.
`GROUP BY`, `HAVING`, `COUNT(DISTINCT ...)`, `SUM`, `AVG` and conditional `CASE` expressions.
CTEs for multi-stage analytical queries and repeat purchasing analysis.
Window functions including `RANK()`, `DENSE_RANK()`, `ROW_NUMBER()` and `SUM() OVER (...)`.
`TIMESTAMPDIFF()` for delivery duration and promised-versus-actual delivery analysis.
`EXISTS` and `UNION ALL` for validation and analytical workflows.
Example: compare recorded and strict on-time delivery using the order-level timestamps (MySQL):
```sql
SELECT
    COUNT(*) AS total_orders,
    ROUND(100.0 * AVG(CASE WHEN delivery_status = 'On Time'
                          THEN 1 ELSE 0 END), 2) AS recorded_on_time_pct,
    ROUND(100.0 * AVG(CASE WHEN actual_delivery_time <= promised_delivery_time
                          THEN 1 ELSE 0 END), 2) AS strict_on_time_pct
FROM quick_commerce.orders;
```
This example assumes the validated ISO-format timestamps are consistently stored or have been converted to temporal types. It illustrates the metric logic; the complete SQL analysis should be supplied as a separate SQL file.
🔗 Power BI Data Model
The report uses eight tables (seven imported source tables and one generated Calendar table) with eight relationships. It is a multi-table relational reporting model rather than a pure star schema.
Relationship	Cardinality / filtering
Calendar[Date] → orders[order_date_only]	1:* / single
Calendar[Date] → inventory[date]	1:* / single
customers[customer_id] → orders[customer_id]	1:* / single
products[product_id] → inventory[product_id]	1:* / single
products[product_id] → order_items[product_id]	1:* / single
orders[order_id] ↔ order_items[order_id]	1:1 / both
orders[order_id] ↔ delivery_performance[order_id]	1:1 / both
orders[order_id] ↔ customer_feedback[order_id]	1:1 / both
The one-to-one relationships reflect the observed dataset and would need to be reconsidered for a production dataset containing multiple item lines or feedback records per order. Calendar filtering uses order date for order-related analysis and inventory date for stock analysis.
Representative DAX measures
```dax
Total Orders = COUNTROWS(orders)

Total Sales = SUM(orders[order_total])

Average Order Value = DIVIDE([Total Sales], [Total Orders], 0)

Average Delivery Time = AVERAGE(orders[actual_duration_minutes])

Strict On Time Rate = DIVIDE([Strict On Time Orders], [Total Orders], 0)

Repeat Customer Rate = DIVIDE([Repeat Customers], [Unique Customers], 0)

Damage to Receipt Ratio = DIVIDE([Total Damaged Stock], [Total Stock Received])
```
📈 Dashboard Pages
Page	KPIs and analysis
1. Executive Overview	Order sales, order count, AOV, purchasing customers, average delivery time; monthly sales, segment sales, delivery status and rating distribution
2. Delivery & Operations	Delivery time, recorded and strict on-time rates, delayed orders and rate gap; hourly demand, on-time comparison, duration by distance and negative feedback by status
3. Customer Experience	Purchasing customers, repeat purchase rate, average rating, CSAT and negative feedback rate; purchase behaviour, sentiment, feedback category and repeat rate by segment
4. Inventory Intelligence	Inventory records, receipts, damage, damage-to-receipt ratio and anomaly rate; category and shelf-life comparisons, monthly stock trends and product investigation table
🔑 Key Dashboard KPIs
Full analysed dataset, with filters cleared. Currency is presented as INR for this portfolio scenario.
KPI	Result
Total orders	1,061
Total order sales	₹23,63,299.50
Average order value	₹2,227.43
Unique purchasing customers	885
Average delivery time	19.32 min
Recorded on-time orders	741
Recorded on-time rate	69.84%
Strict on-time orders	395
Strict on-time rate	37.23%
Recorded delayed orders	320
On-time rate gap	32.61 pp
Repeat customers	159
Repeat customer rate	17.97%
Average rating	3.38 / 5
Customer satisfaction score (CSAT)	52.12%
Negative feedback rate	30.91%
Inventory records	75,172
Stock received	147,526
Damaged stock	80,268
Damage-to-receipt ratio	54.41%
Stock damage anomaly records	29,255
Stock damage anomaly rate	38.92%
🔍 Comparison with the Reference Project
The dataset and project direction were taken from Kunal Topare’s Blinkit Orders Analytics Dashboard. The reference README and SQL script were reviewed to compare shared metrics. The table below distinguishes the reference author's reported results from the results of this implementation.
Comparable metric	Reference README	This implementation
Total orders	5,000	1,061

Total order sales	₹11.01M (rounded)	₹2,363,299.50
Average order value	₹2,201.86	₹2,227.43
Average delivery time	19.43 min	19.32 min
Recorded on-time delivery rate	69.40%	69.84%
Average rating	3.34	3.38
Customer master records	2,500	2,500
Product master records	268	268
Average delivery distance	2.72 km	2.68 km
Reconciliation status: The local order count is 21.22% of the reference-reported count (3,939 fewer records). The local orders, order items, delivery and feedback tables each contain 1,061 rows. The difference is already present in the SQL database; it is not explained solely by Power BI visual formatting. Both projects calculate actual delivery duration from the order and actual delivery timestamps, and recorded on-time performance from the source status. The raw reference CSV contents have not been independently counted, so the cause of the discrepancy remains unconfirmed. An incomplete import, different file version or other source-scope difference should be investigated before claiming full reproduction.
The 885 purchasing customers in this report are not equivalent to the 2,500 registered customers in the reference. Marketing metrics and unreconciled product revenue are deliberately excluded. All results in this README represent the current implementation, not the reference project's larger dataset.
💡 Key Business Insights & Recommendations
Finding	Recommended next action
Delivery KPI discrepancy: 346 orders recorded as on time arrived after their promised timestamp. Recorded and strict rates differ by 32.61 pp.	Confirm any permitted grace period, define SLA adherence explicitly and monitor both measures.
Customer dissatisfaction: Negative feedback rises from 28.34% for recorded on-time orders to 38.78% for significantly delayed orders (+10.44 pp).	Investigate severe delays and test proactive customer updates and service recovery. The association does not establish causation.
Repeat purchasing: 159 of 885 purchasing customers ordered more than once; 726 ordered once during the observed period.	Evaluate second-order incentives and cohort-based repeat purchasing using a longer and more complete observation period.
Hourly demand: 00:00 and 04:00 each have 53 orders; 15:00 has 32. The observed distribution is relatively even.	Validate demand patterns with more operational data before changing staffing schedules.
Delivery distance: Average delivery duration is 19.83 minutes in the 0–1 km group and 18.90 minutes in the 3–5 km group.	Investigate preparation time, dispatch capacity and other possible drivers rather than attributing delays to distance alone.
Inventory damage: Household Care has a 68.22% damage-to-receipt ratio; three products exceed 100% at the aggregate level.	Prioritise stock reconciliation, handling and damage reporting checks for these products.
Shelf life: The 1–7 day group has a 59.59% damage-to-receipt ratio versus 52.42% for above 90 days.	Review handling and rotation practices, and obtain expiry and stock balance data before estimating wastage.
Customer Segment Repeat Purchase Analysis
The completed Customer Experience page displays the following repeat purchase rates:
Customer segment	Repeat purchase rate
Premium	18.92%
New	18.89%
Inactive	17.37%
Regular	16.74%
The spread is small (2.18 percentage points between highest and lowest). Segment definitions are source-provided, and these percentages measure observed repeat purchasing rather than lifetime retention. Further data is needed before prioritising specific segments for retention programmes.
Products Requiring Investigation
Product ID	Product	Received	Damaged	Damage / receipts
709916	Detergent	295	324	109.83%
448752	Toilet Cleaner	292	300	102.74%
767398	Dish Soap	330	338	102.42%
These are flags for investigation, not proven stock-recording errors.
📏 Important Metric Definitions
Metric	Definition
Order sales	Sum of `orders.order_total`; not reconciled product revenue
AOV	Order sales / order count
Actual delivery duration	Actual delivery timestamp − order timestamp, in minutes
Delivery delay	Actual delivery timestamp − promised delivery timestamp, in minutes
Recorded on-time rate	Orders with source status `On Time` / total orders
Strict on-time rate	Orders delivered at or before promised timestamp / total orders
On-time rate gap	(Recorded rate − strict rate) × 100, in percentage points
Repeat customer rate	Distinct purchasing customers with multiple orders / distinct purchasing customers in current filter period
CSAT	Feedback records rated 4 or 5 / all feedback records
Negative feedback rate	Feedback records labelled Negative / all feedback records
Damage-to-receipt ratio	Sum of damaged stock / sum of stock received; undefined if receipts are zero
Stock damage anomaly rate	Inventory rows with damaged stock greater than stock received / all inventory rows
The original `delivery_time_minutes` field is not used as elapsed delivery duration: inspected records indicated it represents a difference relative to the promised time. Duration is instead derived from order and actual delivery timestamps.
⚠️ Data Limitations & Responsible Interpretation
Dataset scope: This implementation analyses 1,061 imported orders, versus 5,000 reported by the reference. The raw-file and database row counts must be reconciled before claiming a full-dataset reproduction. No reference KPI was substituted for a local result.
Order-item mismatch: All 1,061 recorded item totals fail reconciliation against order totals at ₹0.01 tolerance. Recorded item value totals ₹10,43,018.22 versus ₹23,63,299.50 in order sales, a difference of ₹13,20,281.28. Product-level revenue and basket analysis are therefore not presented as reliable conclusions.
Inventory limitations: Opening stock, closing stock, expiry and stock movement history are unavailable. Damage can relate to previously received stock. The damage-to-receipt ratio is not a verified wastage rate or percentage of incoming stock damaged.
Customer limitations: Repeat purchasing is measured within the selected observation window, not as lifetime retention or churn. Customer segment labels are supplied by the dataset rather than independently verified.
Delivery limitations: Recorded on-time status may reflect a tolerance window; this cannot be assumed to be any real company's policy. Delay reasons and partner/store data have limited variability for root-cause or performance ranking.
Scope exclusions: Cancellation and marketing/ROAS analysis are not part of this report. The dataset does not establish actual business impact from the proposed recommendations.
🚀 How to Run the Project
Download or clone this repository from its GitHub Code menu after the project files have been added.
Install MySQL 8.0, MySQL Workbench, Power BI Desktop and any required MySQL connector.
Create or restore the `quick_commerce` database and import the seven authorised source CSV tables using the field definitions in the data dictionary. A complete database dump is not included in this documentation package.
Open sql/quick_commerce_analysis.sql in MySQL Workbench and run the analytical statements. Use the imported row counts above to check the scope before comparing results.
Open the PBIX file from the `dashboard` folder in Power BI Desktop when available. To refresh, configure the local MySQL server and credentials under data source settings. Prefer a read-only reporting account.
Clear filters and compare the report with the KPI table. Use Ctrl+click on navigation buttons in Desktop editing mode.
The PDF and screenshots provide static previews; the PBIX is required for interactive exploration. Use your own local database credentials and never publish them.
📚 Learning Outcomes
SQL-based business analysis · relational data modelling · data-quality validation · Power Query transformations · DAX and filter context · KPI definition · operational analysis · interactive report design · communicating evidence-based recommendations.
Acknowledgements
Dataset source as identified by the project author, repository layout and quick-commerce analytics reference: Kunal Topare — Blinkit Orders Analytics Dashboard. The analysis, report scope, metric definitions and numerical results documented here describe this implementation. Dataset provenance and redistribution rights must be verified separately before publishing source files.
👤 Author
Rudraa Dadhich · GitHub profile
Portfolio project demonstrating SQL, MySQL, Power BI, Power Query, DAX and business intelligence skills.
