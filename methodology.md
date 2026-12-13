# **Project Methodology**

## **Yogurt Category Performance \& Shopper Behavior Analysis**

1. ### **Project Objective**

The objective of this project is to evaluate yogurt category performance and household purchasing behavior using retail transaction data. 



The analysis focuses on comparing national-brand and private-label yogurt products, identifying purchasing patterns, and investigating potential opportunities for category growth. 



The project is designed to simulate the work of a CPG Analyst or Consumer Insights Analyst. 



### **2. Dataset**

**Source:**  The Complete Journey retail transaction dataset

The project uses three primary tables:

* Products: product identifiers, brand classifications, and category descriptions
* Transactions: household purchases, basket information, quantities, sales, and discounts
* Demographics: household-level demographic information



The dataset was imported into DuckDB using CSV files. 



### **3. Tools \& Technologies**

DuckDB - Database management and SQL analysis

SQL - data exploration, filtering, joining, aggregation, and analytical queries

Power BI - interactive dashboard development and data visualization

Excel - Supporting data review and documentation

GitHub - project version control and portfolio presentation



### **4. Data Preparation \& Category Identification**

The initial analysis involved inspecting the database tables, reviewing column names and data types, and evaluating the available product classifications. 

Yogurt products were identified using the COMMODITY\_DESC and SUB\_COMMODITY\_DESC fields. 

The following SQL filtering criteria were applied:

COMMODITY\_DESC LIKE '%yogurt%'

OR

SUB\_COMMODITY\_DESC LIKE '%yogurt%'



The resulting product records were connected to transaction data through the shared PRODUCT\_ID field. 



The initial product catalog contained 749 yogurt product records, classified as:

* **National:** 534 products
* **Private:** 215 products



### **5. Analytical Approach**

The analysis is organized into several workstreams. 

**A. Category Performance**

* total recorded sales 
* total units purchased 
* number of transaction lines
* purchasing households
* shopping baskets 



**B. National vs. Private-Label Performance**

* sales by brand classification 
* units sold by brand classification
* purchasing households
* sales per unit
* product assortment comparison



**c. Shopper Purchasing Behavior**

* household purchasing frequency 
* repeat-purchase rates
* shopping basket activity 
* differences between national-brand and private-label purchasing patterns



**D. Household Demographic Segmentation**

* Households characteristics 
* purchasing patterns across demographic segments 
* differences in category and brand-type purchasing behavior



**E. Promotional Performance**

* retail discount activity 
* coupon usage
* relationship between discounts and purchasing activity



Additional analyses will be determined by available data fields and validation results. 



### **6. Preliminary Analytical Findings**

Initial SQL queries identified the following yogurt category results:

* 46,446 transactions lines
* 1,795 purchasing households
* 18,386 shopping baskets 
* 76,739 units purchased 
* $63,676.09 in recorded



National-brand products accounted for $49,682.16 in recorded sales, compared with $13,993.93 for private-label products. 

The observed repeat-purchase rate was 78.3% for national brands and 63.9% for private-label products. 

These findings are preliminary and will be revisited as the analysis expands. 



### **7. Data Limitations \& Considerations**

* The dataset represents a defined retail sample and should not be treated as a complete representation of the U.S. yogurt market. 
* Brand classifications currently distinguish National and Private rather than individual recognizable consumer brands
* Repeat purchasing during the dataset observation period does not independently establish long-term brand loyalty. 
* Sales per unit may be influenced by differences in package size, product assortment, and product mix. 
* Product classifications may include multiple yogurt varieties and formats. Greek yogurt has not been isolated as a separate segment. 
* Demographic and promotional analyses are pending further data inspection. 
* Findings describe observed associations and should not automatically be interpreted as causal relationships. 



### **8. Reporting \& Visualization**

The final analysis will be presented through an interactive Power BI dashboard and an executive summary report. 

The dashboard will organize findings into category performance, product comparison, shopper behavior, and promotional analysis. 

The executive summary will translate validated analytical findings into practical category management and CPG business recommendations. 



**Project Status:** Initial database exploration and category performance analysis completed. Additional SQL analysis, data validation, and dashboard development in progress. 

### 

