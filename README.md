
# 🍕 Pizza Sales Analysis | SQL + Power BI

## 📌 Project Overview

This project analyzes pizza sales data to understand overall sales performance, revenue trends, product performance, customer ordering patterns, and operational demand.

The project follows a complete data analytics workflow:

**Raw Data → MySQL → SQL Analysis → Data Export → Power BI → Dashboard → Business Insights**

The objective was to answer practical business questions such as:

- How much revenue was generated?
- How many orders were placed?
- How many pizzas were sold?
- Which pizza categories generate the most revenue?
- Which pizzas are the top performers?
- What are the busiest ordering hours?
- Which pizza sizes contribute the most revenue?
- How does revenue change over time?

---

## 🎯 Business Problem

A pizza restaurant has a large amount of historical sales data but needs a clear way to understand its business performance.

The objective of this analysis is to transform raw transactional data into actionable business insights that can help management:

- Identify high-performing products
- Understand customer ordering patterns
- Identify peak operating hours
- Compare pizza categories
- Compare pizza sizes
- Monitor revenue trends
- Support data-driven business decisions

---

## 🗂️ Dataset

The dataset contains four main tables:

| Table | Description |
|---|---|
| `orders` | Contains order date and time information |
| `order_details` | Contains individual pizza orders and quantities |
| `pizzas` | Contains pizza size and pricing information |
| `pizza_types` | Contains pizza names and categories |

### Database Relationships

```text
orders
   │
   │ order_id
   ▼
order_details
   │
   │ pizza_id
   ▼
pizzas
   │
   │ pizza_type_id
   ▼
pizza_types
````

---

## 🛠️ Tools & Technologies

* **MySQL** – Database management and SQL analysis
* **SQL** – Data exploration, transformation, aggregation, and business analysis
* **Power BI** – Interactive dashboard and visualization
* **Excel** – Data inspection and intermediate data handling
* **GitHub** – Project documentation and version control

---

## 🔍 SQL Analysis

The SQL analysis focused on answering important business questions.

### Key Analysis Performed

1. Total number of orders
2. Total pizzas sold
3. Total revenue
4. Daily revenue
5. Revenue by pizza category
6. Best-selling pizzas
7. Bottom-performing pizzas
8. Orders by hour
9. Average order value
10. Revenue by pizza size
11. Top 10 pizzas by revenue

### Revenue Calculation

Revenue was calculated using:

```text
Revenue = Quantity × Pizza Price
```

---

## 📊 Key Performance Indicators

| KPI                 |   Value |
| ------------------- | ------: |
| Total Revenue       | 817.86K |
| Total Orders        |     21K |
| Total Pizzas Sold   |     50K |
| Average Order Value |   38.31 |

---

# 📈 Power BI Dashboard

The final Power BI dashboard provides an interactive overview of pizza sales performance.

### KPI Cards

* Total Revenue
* Total Orders
* Total Pizzas Sold
* Average Order Value

### Visualizations

* Daily Revenue Trend
* Revenue by Pizza Size
* Top 10 Pizzas by Revenue
* Top 10 Pizzas – Revenue Comparison
* Revenue by Category
* Orders by Hour of Day

### Interactive Filters

* Date
* Pizza Category
* Pizza Size

---

## 📷 Dashboard Preview

![Pizza Sales Dashboard](images/pizza-sales-dashboard.png)

---

# 💡 Business Insights

### 1. Overall Revenue

The business generated approximately **817.86K in total revenue** from approximately **21K orders**.

### 2. Pizza Sales Volume

Approximately **50K pizzas were sold**, indicating a high volume of individual pizza sales.

### 3. Category Performance

The **Classic** category generated the highest revenue among the major pizza categories.

### 4. Top Revenue-Generating Pizza

**The Thai Chicken Pizza** was one of the strongest revenue-generating products, generating approximately **43.43K in revenue**.

### 5. Other High-Performing Pizzas

Other high-performing pizzas included:

* The Barbecue Chicken Pizza
* The California Chicken Pizza
* The Classic Deluxe Pizza
* The Spicy Italian Pizza

### 6. Peak Ordering Periods

Orders were concentrated around the main lunch and evening operating periods.

This information can help restaurant management plan:

* Staff scheduling
* Food preparation
* Inventory availability
* Kitchen capacity

### 7. Pizza Size Performance

Larger pizza sizes contributed a substantial portion of overall revenue, making size-level analysis useful for understanding purchasing behavior.

### 8. Product Concentration

A relatively small group of pizzas generated a significant share of revenue.

This suggests that high-performing products should receive particular attention when planning inventory, promotions, and menu strategy.

---

# 📁 Project Structure

```text
pizza-sales-analysis/
│
├── README.md
│
├── dataset/
│   └── README.md
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_validation.sql
│   ├── 03_basic_analysis.sql
│   ├── 04_sales_analysis.sql
│   ├── 05_final_analysis.sql
│   │
│   └── results/
│       ├── category_sales.sql
│       ├── daily_sales.sql
│       ├── hourly_sales.sql
│       ├── kpi_summary.sql
│       └── size_sales.sql
│
├── powerbi/
│   └── Pizza_Sales_Dashboard.pbix
│
└── images/
    └── pizza-sales-dashboard.png
```

---

# 🚀 Project Workflow

```text
Raw Dataset
     ↓
Data Import
     ↓
MySQL Database
     ↓
Data Validation
     ↓
SQL Analysis
     ↓
Aggregated Analysis Results
     ↓
Power BI
     ↓
Dashboard Development
     ↓
Business Insights
```

---

# 🧠 Key Learnings

This project helped strengthen practical knowledge of:

* Relational database design
* Primary keys and foreign keys
* Database relationships
* SQL joins
* Aggregate functions
* `GROUP BY`
* `ORDER BY`
* `COUNT()`
* `SUM()`
* `AVG()`
* Time-based analysis
* Revenue calculations
* KPI creation
* Data visualization
* Power BI dashboard development
* Business-oriented data analysis

The most important learning was connecting **technical SQL analysis with actual business questions and decisions**.

---

# 📌 Future Improvements

The project can be extended with:

* Weekday vs weekend analysis
* Monthly and quarterly revenue analysis
* Year-over-year comparisons
* Profitability analysis
* Ingredient-level analysis
* Customer segmentation
* Customer lifetime value
* Sales forecasting
* Advanced DAX measures
* Automated data refresh
* Interactive drill-through reports

---

# 👤 Author

**Nidhi Tripathi**

Aspiring Business Intelligence & Data Analytics Professional.

This project demonstrates practical skills in:

**SQL | Data Analysis | Power BI | Business Intelligence**

---

## ⭐ Project Objective

The goal of this project was not simply to create charts.

The complete analytics workflow was:

```text
Raw Data
   ↓
Database Design
   ↓
SQL
   ↓
Data Analysis
   ↓
KPIs
   ↓
Power BI
   ↓
Dashboard
   ↓
Business Insights
```

This project demonstrates how raw transactional data can be converted into meaningful information for business decision-making.

````

### In VS Code

Your folder should eventually look like:

```text
Pizza Sales Analysis/
│
├── README.md
├── sql/
├── powerbi/
├── images/
└── dataset/
````

Then **save `README.md`**, open it in VS Code's Markdown preview (`Ctrl + Shift + V`), and you'll see how it will render on GitHub.
