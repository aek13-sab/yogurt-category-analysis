# **Yogurt Category Performance \& Shopper Behavior Analysis**

An end-to-end CPG analytics project examining yogurt category performance, shopper purchasing behavior, brand mix, and promotional trends using SQL and Power BI.



#### **Project Overview**

This project uses retail transaction data to explore how shoppers purchase yogurt and how national and private-label products perform within the category.

Using DuckDB and SQL, I analyzed transaction-level, product, and household data to identify category trends and purchasing patterns. I then developed an interactive Power BI dashboard to communicate findings through business-focused visualizations.



**Tools:** SQL, DuckDB, Power BI, Excel

**Dataset:** The Complete Journey retail transaction dataset

**Analysis Period:** 102 weeks



#### **Business Objectives**

* Evaluate overall yogurt category sales and unit performance.
* Compare national and private-label brand performance.
* Analyze household purchasing and repeat-purchase behavior.
* Explore available household demographic characteristics.
* Examine promotional activity and weekly sales trends.
* Translate transaction data into actionable category insights.



#### **Dashboard**

**### Category Performance**



**!\[Category Performance](power%20bi/dashboard%20screenshots/01%20category%20performance.png)**



**### Shopper Insights**



**!\[Shopper Insights](power%20bi/dashboard%20screenshots/02%20shopper%20insights.png)**



**### Promotional \& Weekly Trends**



**!\[Promotional \& Weekly Trends](power%20bi/dashboard%20screenshots/03%20promotional%20weekly%20trends.png)**



The Power BI dashboard is organized into three sections:

1. **Category Performance -** Sales, units, purchasing households, shopping baskets, and national versus private-label performance.
2. **Shopper Insights -** Household demographics, category participation, and repeat-purchase behavior.
3. **Promotional \& Weekly Trends -** Discount activity, weekly yogurt sales, and yogurt's share of total grocery sales.



#### **Key Findings**

* **$63,676.09** in yogurt sales across **76,739 units.**
* National brands contributed approximately **78% of category sales** and **62% of units sold.**
* **1,795 households** purchased yogurt during the observation period.
* **83.2%**  of yogurt-buying households made purchases in at least two distinct baskets.
* **67.4%** of yogurt transaction lines included a recorded discount.
* National-brand transaction lines had a higher discount incidence than private-label lines: **92.8% versus 21.5%.**
* Average weekly yogurt sales were **$624.28,** representing an average of **0.79% of total grocery sales.**



#### **SQL Analysis**

The SQL scripts document the analysis process, from initial data exploration through category, shopper, demographic, promotional, and time-series analysis.

|**Script**|**Analysis**|
|-|-|
|01\_data\_exploration.sql|Data structure and product exploration|
|02\_category\_performance.sql|Category sales and brand-type performance|
|03\_shopper\_behavior.sql|Household purchasing and repeat purchases|
|04\_demographic\_analysis.sql|Household demographic distributions|
|05\_promotional\_analysis.sql|Discounts and promotional activity|
|06\_time\_series\_analysis.sql|Weekly sales and category contribution|



#### **Methodology**

1. Explored the product, transaction, and household demographic datasets.
2. Identified yogurt products using product category and subcategory descriptions.
3. Joined transaction records with product information to isolate yogurt purchases.
4. Used SQL aggregations and calculations to evaluate category performance, shopper behavior, discounts, and weekly trends.
5. Exported aggregated datasets for visualization in Power BI.
6. Developed an interactive dashboard to communicate key findings.



#### **Limitations**

This analysis reflects the households and transactions represented in The Complete Journey dataset and should not be interpreted as a measure of the entire retail market.

Demographic analysis is based on 801 available household demographic records, rather than all 1,795 yogurt-buying households. Repeat purchasing refers to multiple distinct baskets within the observation period and does not establish long-term customer loyalty.

The analysis is descriptive and does not establish causal relationships between promotions and purchasing behavior.



#### **Project Deliverables**

* SQL analysis scripts
* Processed datasets
* Interactive Power BI dashboard
* Executive summary
* Data dictionary and methodology documentation

