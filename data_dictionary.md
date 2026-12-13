# **Data Dictionary**

## **Yogurt Category Performance \& Shopper Behavior Analysis**



### **Project Overview**

This project uses The Complete Journey retail transaction dataset to analyze yogurt category performance, purchasing behavior, and differences between national-brand and private-label products. 

The database currently contains 3 imported tables:

* products
* transactions
* demographics



The following documentation reflects the columns inspected and verified so far. 



1. #### **Products Table**

**Purpose:** Contains product-level information used to identify yogurt products and classify them by brand and category.

|**Column**|**Data Type**|**Description**|
|-|-|-|
|PRODUCT\_ID|BIGINT|Unique identifier assigned to each product|
|MANUFACTURER|BIGINT|Identifier for the product manufacturer|
|DEPARTMENT|VARCHAR|Grocery department associated with the product.|
|BRAND|VARCHAR|Brand classification; observed values include National and Private|
|COMMODITY\_DESC|VARCHAR|Broad product category classification|
|SUB\_COMMODITY-DESC|VARCHAR|More specific product category classification|
|CURR\_SIZE\_OF\_PRODUCT|VARCHAR|Product package size as recorded in the dataset|



**Yogurt identification:** Products are currently identified using records where COMMODITY\_DESC or SUB\_COMMODITY\_DESC contains the term "yogurt". 



**Initial product catalog results:**

* 749 yogurt product records
* 534 National product records
* 215 Private product records



#### 2\. **Transactions Table**

**Purpose:** Contains transaction-level product purchases and sales information. Each record represents a product line within a shopping basket. 

|**Column** |**Data Type**|**Description**|
|-|-|-|
|household\_key|BIGINT|Identifier for the purchasing household. |
|BASKET\_ID|BIGINT|Identifier for an individual shopping basket. |
|DAY |BIGINT|Day identifier associated with the transaction. |
|PRODUCT\_ID|BIGINT|Product identifier used to connect transactions to the Products table. |
|QUANTITY|BIGINT|Quantity of the product purchased. |
|SALES\_VALUE|DOUBLE|Recorded sales value for the transaction line. |
|STORE\_ID|BIGINT|Identifier for the store where the purchase occurred. |
|RETAIL\_DISC|DOUBLE|Recorded retail discount. |
|TRANS\_TIME|VARCHAR|Transaction time as recorded in the dataset.|
|WEEK\_NO|BIGINT|Week identifier associated with the transaction. |
|COUPON\_DISC|DOUBLE|Recorded coupon discount.|
|COUPON\_MATCH\_DISC|DOUBLE|Recorded coupon match discount.|



#### **3. Demographics Table**

**Purpose:** Contains household-level demographic information that may support shopper segmentation. 

**Status:** Table imported successfully. Column names, data types, and definitions are pending inspection. 



#### **4. Table Relationships**

The primary relationship is used in the current analysis is: 



**products.PRODUCT\_ID to transactions.PRODUCT\_ID**



This relationship connects product classifications and brand information to actual purchase transactions. 

The household\_key field will also be used to connect transaction activity with household demographic information, subject to verification of the Demographics table structure. 



#### **5. Important Definitions**

**Transaction line:** a recorded product purchase within a shopping basket

**Purchasing household:** a distinct household identifier with at least one qualifying yogurt purchase. 

**Shopping basket:** a distinct basket containing at least one qualifying yogurt purchase.

**Units sold:** sum of the recorded transaction quantities.

**Sales:** sum of recorded transaction sales values

**Repeat-purchasing household:** a household with qualifying purchases in at least 2 distinct baskets

**Sales per unit:** total recorded sales divided by total recorded units



**Documentation note:** Definitions and table descriptions will be updated as additional data validation and analysis are complete. 



