# 📊 TechMart Sales Analytics — PostgreSQL

A hands-on **Sales Analytics project built with PostgreSQL** to analyze customer behavior, product performance, sales trends, and revenue using real-world analytical SQL techniques.

This project was created to strengthen practical SQL skills by working with a relational sales database and answering business questions through progressively complex queries.

---

## 🎯 Project Objective

TechMart is a fictional e-commerce business selling products across categories such as laptops, smartphones, monitors, audio devices, and accessories.

The objective of this project is to:

* Analyze sales and revenue performance
* Identify high-value customers
* Analyze product and category performance
* Track monthly sales trends
* Compare customer spending against the average
* Rank customers based on revenue
* Practice writing production-style analytical SQL queries
* Perform basic data-quality validation

---

## 🗂️ Database Structure

The project consists of four main tables:

```text
customers
    │
    │ customer_id
    ▼
orders
    │
    │ order_id
    ▼
order_items
    │
    │ product_id
    ▼
products
```

### Customers

Stores customer information.

* `customer_id` — Primary Key
* `customer_name`
* `city`
* `gender`
* `signup_date`
* `email`
* `phone_number`

### Products

Stores product information.

* `product_id` — Primary Key
* `product_name`
* `category`
* `price`
* `stock_quantity`

### Orders

Stores order-level information.

* `order_id` — Primary Key
* `customer_id` — Foreign Key
* `order_date`
* `order_status`

### Order Items

Stores individual products included in each order.

* `order_item_id` — Primary Key
* `order_id` — Foreign Key
* `product_id` — Foreign Key
* `quantity`

---

## 📌 Dataset

The project contains:

| Table       | Records |
| ----------- | ------: |
| Customers   |      20 |
| Products    |      20 |
| Orders      |      50 |
| Order Items |     100 |

The dataset includes multiple order statuses, including:

* Placed
* Pending
* Shipped
* Delivered
* Cancelled

Cancelled orders are excluded from revenue-related analysis.

---

## 🛠️ Technologies Used

* **PostgreSQL**
* **pgAdmin**
* SQL
* Git
* GitHub

---

## 📚 SQL Concepts Practiced

### DDL — Data Definition Language

```sql
CREATE TABLE
ALTER TABLE
DROP TABLE
```

Used to create and modify the database structure.

### DML — Data Manipulation Language

```sql
INSERT
UPDATE
DELETE
```

Used to insert, modify, and remove records.

### Constraints

```sql
PRIMARY KEY
FOREIGN KEY
NOT NULL
UNIQUE
CHECK
```

Used to maintain data integrity and enforce relationships between tables.

### Filtering & Sorting

```sql
WHERE
IN
BETWEEN
LIKE
IS NULL
IS NOT NULL
ORDER BY
LIMIT
```

### Aggregations

```sql
COUNT()
SUM()
AVG()
MIN()
MAX()
```

### Grouping

```sql
GROUP BY
HAVING
```

### Joins

```sql
INNER JOIN
LEFT JOIN
RIGHT JOIN
```

### Common Table Expressions

```sql
WITH ... AS (...)
```

Multiple CTEs were used to break complex analytical problems into logical steps.

### Window Functions

```sql
RANK() OVER()
AVG() OVER()
SUM() OVER()
```

Used for ranking, overall averages, and analytical calculations.

### Date Functions

```sql
DATE_TRUNC()
EXTRACT()
```

Used for monthly and time-based sales analysis.

### Transactions

```sql
BEGIN
COMMIT
ROLLBACK
SAVEPOINT
ROLLBACK TO SAVEPOINT
```

Used to understand transaction control and rollback behavior.

### Indexes

```sql
CREATE INDEX
DROP INDEX
```

Used to understand query-performance optimization.

---

# 📈 Business Questions Answered

The project contains a series of progressively challenging analytical questions.

### 1. Total Revenue

**Question:** What is the total revenue excluding cancelled orders?

Used:

* Multiple CTEs
* `INNER JOIN`
* `SUM()`
* Filtering

---

### 2. Top 5 Products by Revenue

**Question:** Which five products generated the highest revenue?

Metrics calculated:

* Total quantity sold
* Total revenue

Used:

```sql
GROUP BY
ORDER BY
LIMIT
```

---

### 3. Top Customers by Spending

**Question:** Which five customers spent the most?

Metrics calculated:

* Total orders
* Total items purchased
* Total spending

Used:

```sql
COUNT(DISTINCT order_id)
SUM(quantity)
SUM(quantity * price)
```

---

### 4. Returning Customers

**Question:** Which customers placed more than one non-cancelled order?

Used:

```sql
GROUP BY
COUNT(DISTINCT order_id)
HAVING
```

This demonstrated the difference between `WHERE` and `HAVING`.

---

### 5. Highest-Revenue City

**Question:** Which city generates the highest revenue?

Used:

* Four-table joins
* `COUNT(DISTINCT order_id)`
* Revenue calculation
* Aggregation
* Sorting

---

### 6. Highest-Revenue Product per Category

**Question:** For each product category, which product generated the highest revenue?

This was one of the more advanced analytical queries.

Used:

```sql
CTE
GROUP BY
RANK()
OVER(PARTITION BY ...)
```

The solution followed a two-stage analytical process:

```text
Raw transactions
      ↓
Product-level aggregation
      ↓
Revenue ranking within category
      ↓
Highest-ranked product
```

---

### 7. Customers Above Average Spending

**Question:** Which customers have spending above the average customer spending?

Used:

```sql
AVG(total_revenue) OVER()
```

This demonstrated how window functions can calculate an overall metric while retaining individual customer rows.

---

### 8. Monthly Sales Performance

**Question:** How do revenue and order volume change month by month?

Metrics:

* Monthly orders
* Monthly revenue
* Average order value

Used:

```sql
DATE_TRUNC('month', order_date)
COUNT(DISTINCT order_id)
SUM(quantity * price)
```

---

### 9. Final Customer Revenue Analysis

**Question:** For every customer, what is their total spending, ranking, and difference from the average customer spending?

Used:

```sql
CTEs
AVG() OVER()
RANK() OVER()
```

The final analytical flow:

```text
Customer transactions
        ↓
Customer-level revenue
        ↓
Overall average revenue
        ↓
Customer ranking
        ↓
Difference from average
```

---

# 🔍 Data Quality Checks

Before performing the analysis, basic data-quality checks were performed.

Examples included:

```sql
SELECT COUNT(*) FROM customers;

SELECT COUNT(*) FROM products;

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM order_items;
```

Additional validation included checking for unexpected `NULL` values and verifying relationships between tables.

---

# 💡 Key Learnings

This project helped strengthen several practical SQL skills:

* Translating business questions into SQL queries
* Understanding one-to-many relationships
* Avoiding duplicate counting with `COUNT(DISTINCT ...)`
* Choosing between `WHERE` and `HAVING`
* Using CTEs to simplify complex queries
* Understanding when to use `GROUP BY` vs window functions
* Using `PARTITION BY` for category-level analysis
* Calculating running and overall metrics with window functions
* Performing time-based analysis using PostgreSQL date functions
* Building analytical queries from multiple related tables
* Validating data before performing analysis

---

# 🚀 Project Highlights

Some of the most important analytical patterns demonstrated in this project:

### Revenue Calculation

```sql
SUM(quantity * price)
```

### Unique Order Count

```sql
COUNT(DISTINCT order_id)
```

### Overall Average

```sql
AVG(total_revenue) OVER()
```

### Ranking

```sql
RANK() OVER(
    ORDER BY total_revenue DESC
)
```

### Ranking Within Categories

```sql
RANK() OVER(
    PARTITION BY category
    ORDER BY total_revenue DESC
)
```

### Monthly Analysis

```sql
DATE_TRUNC('month', order_date)
```

---

# 📁 Project Structure

```text
TechMart-Sales-Analytics/
│
├── README.md
│
├── 01_Database_Setup/
│   └── create_tables.sql
│
├── 02_Data_Insertion/
│   ├── customers.sql
│   ├── products.sql
│   ├── orders.sql
│   └── order_items.sql
│
├── 03_Data_Quality/
│   └── data_quality_checks.sql
│
├── 04_Analytics/
│   ├── revenue_analysis.sql
│   ├── product_analysis.sql
│   ├── customer_analysis.sql
│   └── sales_trends.sql
│
└── 05_Advanced_Analytics/
    └── window_functions.sql
```

> Update the folder names above if your actual GitHub structure differs.

---

# 🎓 What This Project Demonstrates

This project demonstrates my ability to work with **PostgreSQL and analytical SQL** to transform relational sales data into meaningful business insights.

Rather than focusing only on individual SQL commands, the project emphasizes the complete analytical process:

```text
Business Question
       ↓
Understand the Data
       ↓
Identify Tables & Relationships
       ↓
Filter & Transform
       ↓
Aggregate
       ↓
Analyze
       ↓
Validate
       ↓
Generate Business Insight
```

---

## 🔮 Future Improvements

Potential future enhancements include:

* Adding Power BI dashboards
* Adding more realistic transactional data
* Creating customer segmentation
* Calculating customer lifetime value
* Monthly growth and MoM analysis
* Product profitability analysis
* RFM customer segmentation
* Advanced window-function analysis
* Query optimization and execution-plan analysis

---

## 👩‍💻 Author

**Payel Acharyya**

Frontend Developer transitioning toward **Data Analytics**, with hands-on experience in PostgreSQL, SQL, Python, Excel, and analytical problem solving.

---

⭐ If you find this project useful, feel free to explore the SQL scripts and analytical queries in the repository.
