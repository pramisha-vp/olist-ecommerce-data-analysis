# Brazilian E-Commerce Data Analysis (Olist)
Olist Brazilian E-Commerce Data Analysis

An end-to-end analytics project using Python (Pandas) and MySQL to study sales, products, customers, payments, delivery, reviews and sellers on the Olist marketplace (September 2016 to September 2018).

Highlights
Area	Finding
Sales	R$15,843,553.24 total order value (items + freight) across 98,666 orders; average order value R$160.58
Seasonality	November 2017 was the highest-revenue month (R$1,179,143.77)
Products	health_beauty led item revenue; bed_bath_table led items sold
Customers	Only 3.13% of customers were repeat customers
Payments	Credit cards accounted for the largest share of payment value
Delivery	6.62% of orders were late on a calendar-date basis
Satisfaction	Average review score was 4.30 for early deliveries and 2.38 for late ones (reviewed orders only; an association, not proof of cause)
Sellers	The highest-revenue seller did not have the best delivery or review metrics
Documentation
Data preparation and database: cleaning decisions, derived features, MySQL import and validation
Analysis results: all 30 business questions, grouped into seven areas
Workflow
Raw Olist CSVs
Clean and prepare Python / Pandas
Staging tables MySQL
Typed final tables
Validation
30 SQL business questions
Objectives
Measure overall marketplace sales performance
Identify high-performing categories, products and sellers
Compare one-time and repeat customer behaviour
Understand geographical, payment and instalment patterns
Evaluate delivery performance and customer satisfaction
Tools
Tool	Purpose
Python, Pandas	Data inspection, cleaning and preparation
Google Colab	Python development environment
MySQL 8.0, Workbench 8.0.46	Relational database and SQL analysis
Power BI	Dashboard development (not covered in this documentation)
GitHub	Documentation and portfolio hosting
Recommendations
Sales: monitor monthly and seasonal trends, investigate what drove peak months, and track item revenue and freight separately.
Products: keep monitoring health_beauty and watches_gifts, investigate low-scoring categories, and assess high-value low-volume categories separately.
Customers: monitor the repeat rate and explore ways to improve retention.
Payments: monitor credit-card usage, analyse vouchers separately, and study how instalments relate to payment amounts.
Delivery: investigate high late-delivery months (particularly March 2018), focus on slower regions, and flag at-risk orders early.
Satisfaction: follow up on late and undelivered orders and communicate delays proactively.
Sellers: evaluate revenue, delivery reliability and review score together.
Limitations and open items
The data starts and ends with partial months.
Product and operating costs are unavailable, so profit cannot be calculated.
Products are identified by ID because descriptive names are not reliably available.
Some customer and seller postal codes have no geolocation match.
84,383 of the 98,666 orders in order_features have no review score, so review findings cover only a subset of orders.
Reviews are order-level. Category and seller scores are not direct product or seller ratings.
Open: purchase-frequency totals (Q12) differ from actual order rows by 90.
Open: the like-for-like year-on-year comparison (Q3) has not yet been recorded.
Dataset

Brazilian E-Commerce Public Dataset by Olist



