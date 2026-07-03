# Olist Brazilian E-Commerce Analysis

## Project Overview

This project analyzes the Olist Brazilian E-Commerce dataset to understand sales performance, customer behavior, delivery efficiency, and revenue trends. The analysis combines SQL, Python, and Power BI to transform raw transactional data into business insights through data cleaning, exploratory analysis, and interactive dashboards.

The project follows a complete data analytics workflow:
- Data import and database creation using MySQL
- Data cleaning and validation using SQL
- Exploratory Data Analysis (EDA) using Python
- Interactive dashboard development in Power BI
- Business recommendations based on analytical findings


## Project Objectives

- Analyze sales and revenue trends over time.
- Identify the highest-performing product categories.
- Evaluate delivery performance across different states.
- Measure customer retention and repeat purchase behavior.
- Segment customers using RFM (Recency, Frequency, Monetary) analysis.
- Build interactive dashboards to support business decision-making.


## Tools & Technologies

| Tool                                        | Purpose                                          |
|---------------------------------------------|--------------------------------------------------|
| MySQL                                       | Database creation, data import, and SQL analysis |
| Python (Pandas, NumPy, Matplotlib, Seaborn) | Data cleaning, EDA, and visualization            |
| Power BI                                    | Interactive dashboard development                |
| Git & GitHub                                | Version control and project management           |
| VS Code                                     | SQL, Python, and documentation                   |



## Dataset Information

Dataset Name: Olist Brazilian E-Commerce Public Dataset

Source: Kaggle

Dataset Link: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

### Dataset Description

The dataset contains information about orders placed on the Olist marketplace between 2016 and 2018. It includes customer details, products, sellers, payments, reviews, and delivery information, making it suitable for end-to-end business analysis.

### Main Tables Used

| Table          | Description                       |
|----------------|-----------------------------------|
| customers      | Customer information and location |
| orders         | Order status and purchase dates   |
| order_items    | Products purchased in each order  |
| products       | Product details and categories    |
| sellers        | Seller information                |
| order_payments | Payment methods and values        |
| order_reviews  | Customer review scores            |


## Project Workflow

1. Imported the Olist CSV files into MySQL.
2. Created database tables and loaded the data.
3. Performed data quality checks and validation using SQL.
4. Cleaned and verified the dataset.
5. Answered business questions using SQL.
6. Performed Exploratory Data Analysis (EDA) using Python.
7. Created visualizations to identify business trends.
8. Built interactive Power BI dashboards.
9. Summarized key business insights and recommendations.


## Project Structure


```
olist-ecommerce-analysis/
│
├── dashboard/
│   ├── screenshots/
│   │   ├── page1_executive_overview.png
│   │   ├── page2_sales_revenue.png
│   │   ├── page3_delivery_performance.png
│   │   └── page4_customer_insights.png
│   └── olist_analysis.pbix
│
├── dataset/
│   ├── dataset_link.md
│   ├── olist_customers_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   └── olist_order_reviews_dataset.csv
│
├── docs/
│   ├── business_questions.md
│   ├── data_cleaning_notes.md
│   └── business_insights.md
│
├── python/
│   ├── olist_eda.ipynb
│   ├── monthly_revenue.png
│   ├── top_categories.png
│   ├── delivery_by_state.png
│   ├── delay_vs_review.png
│   └── rfm_distribution.png
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_business_analysis.sql
│   └── 04_rfm_analysis.sql
│
├── .gitignore
└── README.md
```

## SQL Analysis

SQL was used to build the database, validate data quality, answer business questions, and perform customer segmentation.

### SQL Files

- **01_database_setup.sql**
  - Created the MySQL database and tables.
  - Imported all Olist CSV files into MySQL.

- **02_data_cleaning.sql**
  - Checked row counts.
  - Identified missing values.
  - Detected duplicate records.
  - Validated delivery dates and review scores.
  - Verified dataset integrity.

- **03_business_analysis.sql**
  - Monthly revenue trend.
  - Top product categories.
  - Delivery performance by state.
  - Repeat customer analysis.
  - Late delivery analysis.
  - Top sellers by category.

- **04_rfm_analysis.sql**
  - Created a customer dimension table.
  - Calculated Recency, Frequency, and Monetary metrics.
  - Identified high-value customers.

## Python Exploratory Data Analysis (EDA)

Python was used to perform exploratory data analysis and visualize important business trends.

### Visualizations Created

- Monthly Revenue Trend
- Top Product Categories by Revenue
- Average Delivery Time by State
- Delivery Delay vs Review Score
- RFM Monetary Distribution

The notebook used libraries including Pandas, NumPy, Matplotlib, Seaborn, and SQLAlchemy to connect with MySQL and analyze the data.

## Power BI Dashboard

An interactive Power BI dashboard was developed to monitor sales performance, customer behavior, and delivery efficiency.

### Dashboard Pages

1. Executive Overview
2. Sales & Revenue Analysis
3. Delivery Performance
4. Customer Insights

### Dashboard Features

- KPI Cards
- Interactive slicers
- Revenue trends
- Customer segmentation
- Delivery performance analysis
- Product category analysis
- Seller performance


## Dashboard Preview

### Executive Overview

![Executive Overview](dashboard/screenshots/page1_executive_overview.png)

### Sales & Revenue Analysis

![Sales](dashboard/screenshots/page2_sales_revenue.png)

### Delivery Performance

![Delivery](dashboard/screenshots/page3_delivery_performance.png)

### Customer Insights

![Customer](dashboard/screenshots/page4_customer_insights.png)

These screenshots provide an overview of the interactive Power BI dashboard, including Executive Overview, Sales & Revenue Analysis, Delivery Performance, and Customer Insights.


## Business Insights

For detailed findings, business recommendations, and analytical observations, refer to:
- `docs/business_insights.md`


## How to Run the Project

1. Download the dataset from Kaggle.
2. Import the CSV files into MySQL using `01_database_setup.sql`.
3. Execute the SQL scripts in order.
4. Run the Python notebook (`olist_eda.ipynb`) for exploratory analysis.
5. Open `olist_analysis.pbix` in Power BI Desktop to explore the dashboards.


## Future Improvements

- Build a predictive sales forecasting model.
- Develop customer churn prediction.
- Automate data refresh using Power BI Service.
- Deploy dashboards to the Power BI Service.
- Create an end-to-end ETL pipeline.
- Build machine learning models for customer lifetime value prediction.

## Project Status

Completed

- [x] SQL Database Design
- [x] Data Cleaning
- [x] Business Analysis
- [x] Python EDA
- [x] Power BI Dashboard
- [x] RFM Customer Segmentation
- [x] Business Documentation


## Author

**Pranavya Ponna**

Aspiring Data Analyst skilled in SQL, Python, Power BI, Tableau, and Excel.

**GitHub:** https://github.com/Pranavya2303

**LinkedIn:** https://www.linkedin.com/in/pranavyaponna


## Skills Demonstrated

- SQL (Joins, Aggregations, Window Functions)
- Data Cleaning & Validation
- Exploratory Data Analysis (EDA)
- Python (Pandas, NumPy, Matplotlib)
- Power BI Dashboard Development
- Customer Segmentation (RFM Analysis)
- Data Visualization
- Business Intelligence & Storytelling
