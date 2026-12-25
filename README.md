# E-commerce & Retail Business Intelligence Project

An end-to-end Business Intelligence project analyzing Brazilian e-commerce operations using Python, PostgreSQL, SQL, and Power BI. The project explores sales performance, product trends, customer behavior, payment methods, delivery operations, and customer satisfaction to generate actionable business insights.

## Dashboard Preview

### 1. Executive Overview
![Executive Overview](screenshots/01_Executive_Overview.png)

### 2. Sales & Product Analysis
![Sales & Product Analysis](screenshots/02_Sales_Product_Analysis.png)

### 3. Customer Insights
![Customer Insights](screenshots/03_Customer_Insights_dashboard.png)

### 4. Delivery & Satisfaction
![Delivery & Satisfaction](screenshots/04_Delivery_Satisfaction.png)

---

## Project Overview

The objective of this project is to analyze an e-commerce business using real-world transactional data and transform raw datasets into meaningful business insights.

The analysis follows an end-to-end workflow:

1. Dataset exploration and understanding.
2. Data quality assessment and cleaning using Python.
3. Database creation and data loading into PostgreSQL.
4. Relational database modeling with primary and foreign keys.
5. Exploratory data analysis using SQL.
6. Advanced data analysis and visualization using Python.
7. Business insights and recommendations.
8. Interactive dashboard development using Power BI.

## Business Questions

This project addresses the following business questions:

**Sales Performance**
- What is the overall Gross Merchandise Value (GMV)?
- How do sales and order volumes change over time?
- Which months demonstrate the highest sales activity?

**Product Performance**
- Which product categories generate the highest GMV?
- Which products contribute the most to sales?
- How concentrated is GMV across product categories?

**Customer Analysis**
- Which Brazilian states and cities have the largest customer bases?
- What proportion of customers make repeat purchases?
- How are customers distributed by purchase frequency?

**Payment Analysis**
- Which payment methods are most frequently used?
- Which payment methods contribute the highest transaction value?

**Delivery & Customer Satisfaction**
- What percentage of eligible delivered orders arrive on time?
- Which states experience more late deliveries?
- How does delivery performance relate to customer review scores?

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains anonymized Brazilian e-commerce transactions from 2016 to 2018.

It consists of nine CSV files covering:

| Dataset | Description |
|---|---|
| Customers | Customer identifiers and locations |
| Orders | Order status and timestamps |
| Order Items | Products, prices, and freight values |
| Order Payments | Payment methods and transaction values |
| Order Reviews | Customer ratings and comments |
| Products | Product attributes and categories |
| Sellers | Seller identifiers and locations |
| Geolocation | Brazilian ZIP-code geographic information |
| Category Translation | Portuguese-to-English category mapping |

The dataset contains approximately 100,000 orders and 1.55 million records across all nine source tables.

**Note:** Raw and processed CSV files are excluded from this repository to keep it lightweight. Download the original dataset from Kaggle to reproduce the analysis.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas | Data manipulation and transformation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Interactive analysis |
| PostgreSQL | Relational database management |
| SQL | Data exploration and business analysis |
| Power BI | Interactive dashboards and reporting |
| DAX | Measures and calculated columns |
| Git & GitHub | Version control and project management |

## Project Structure

```text
Ecommerce-Business-Intelligence/
│
├── notebooks/
│   ├── 01_dataset_exploration.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_python_eda.ipynb
│
├── sql/
│   └── 01_business_exploration.sql
│
├── powerbi/
│   └── Ecommerce_Business_Intelligence.pbix
│
├── reports/
│   ├── business_insights.md
│   └── charts/
│       └── monthly_gmv_trend.png
│
├── screenshots/
│   ├── 01_Executive_Overview.png
│   ├── 02_Sales_Product_Analysis.png
│   ├── 03_Customer_Insights_dashboard.png
│   └── 04_Delivery_Satisfaction.png
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── external/
│
├── .gitignore
└── README.md
```

## Data Analysis Workflow

### 1. Dataset Exploration

- Loaded and inspected all nine datasets.
- Examined dimensions, column names, data types, and memory usage.
- Identified missing values and duplicate records.
- Investigated candidate primary keys and relationships.
- Evaluated data quality issues before cleaning.

### 2. Data Cleaning with Python

Used Pandas and NumPy to:

- Handle missing values based on their business meaning.
- Convert date columns into appropriate datetime formats.
- Validate numeric fields and identify invalid values.
- Standardize column names.
- Preserve legitimate records instead of blindly removing duplicates.
- Export cleaned datasets into the processed data directory.

### 3. PostgreSQL Database Development

- Created the `ecommerce_bi` database.
- Imported all nine datasets into PostgreSQL.
- Validated imported record counts.
- Identified and established primary keys.
- Created six foreign key relationships.
- Validated referential integrity across related tables.

### 4. SQL Exploratory Data Analysis

Performed business-oriented analysis using SQL, including:

- Overall sales and order performance.
- Monthly sales trends.
- Product and category performance.
- Customer and seller geographic analysis.
- Payment method distribution.
- Order status analysis.
- Delivery performance.
- Customer review analysis.
- Repeat purchase behavior and customer segmentation.
- Freight analysis across customer states.

### 5. Python Exploratory Data Analysis

Used Pandas, Matplotlib, and Seaborn to:

- Analyze product category performance.
- Build monthly sales trend visualizations.
- Perform Pareto analysis.
- Analyze customer purchase frequency.
- Segment customers by purchase behavior.
- Evaluate delivery performance across states.
- Compare delivery status with customer satisfaction.

### 6. Power BI Dashboard Development

Developed an interactive Power BI report with four dashboard pages.

**Page 1 — Executive Overview**
- Total GMV
- Total Orders
- Items Sold
- Average Order Value
- On-Time Delivery Rate
- Monthly GMV Trend
- Top 10 Product Categories
- Top 10 Brazilian States by GMV
- Order Status Distribution

**Page 2 — Sales & Product Analysis**
- Top 10 Products by GMV
- Payment Value by Payment Method
- Monthly Order Volume Trend

**Page 3 — Customer Insights**
- Top 10 States by Customer Count
- Top 10 Cities by Customer Count
- Customer Segmentation by Purchase Frequency

**Page 4 — Delivery & Satisfaction**
- On-Time vs Late Delivery Distribution
- Average Customer Review Score by Delivery Status
- Top 10 States by Late Delivery Orders

The report uses DAX measures, calculated columns, relationships, a date table, and interactive slicers.

## Key Business Findings

The analysis produced the following findings:

### Overall Business Performance

| Metric | Result |
|---|---:|
| Total Orders with Items | 98,666 |
| Total Items Sold | 112,650 |
| Total GMV | R$13,591,643.70 |
| Total Freight Charged | R$2,251,909.54 |
| Average Order Value | R$137.75 |
| Average Item Price | R$120.65 |

### Sales & Product Performance

- November 2017 recorded the highest monthly GMV, approximately R$1.01 million.
- Health & Beauty generated the highest category GMV at approximately R$1.26 million.
- The top five product categories contributed approximately 39.74% of total GMV.
- Product category performance indicates that sales are concentrated among a relatively small group of categories.

### Geographic Performance

- São Paulo (SP) generated approximately R$5.20 million in GMV.
- São Paulo contributed approximately 38.28% of total GMV.
- The top three customer states contributed approximately 63.36% of total GMV.

### Customer Behavior

- Approximately 3% of analyzed customers made repeat purchases.
- One-time customers represented the overwhelming majority of the customer base.
- Customer retention and repeat purchasing present opportunities for further investigation.

### Delivery Performance

- On-time delivery rate: 91.89%.
- Late delivery rate: 8.11%.
- Average delivery time for on-time orders: approximately 10.88 days.
- Average delivery time for late orders: approximately 31.52 days.

### Customer Satisfaction

- Average review score: 4.09 out of 5.
- Positive reviews (4–5): 77.07%.
- Negative reviews (1–2): 14.69%.
- On-time orders with reviews had an average score of approximately 4.29, compared with 2.57 for late orders.

These results indicate a strong association between delivery delays and lower customer satisfaction.

For detailed analysis and recommendations, see [`reports/business_insights.md`](reports/business_insights.md).

## Data Limitations & Analytical Considerations

Several limitations were considered to maintain analytical accuracy:

1. **Historical Data:** The dataset covers 2016–2018 and does not represent current market conditions.
2. **Profitability:** The dataset does not provide procurement costs, operating expenses, or actual profit. GMV must not be interpreted as profit or net revenue.
3. **Freight:** Freight value represents the amount charged to customers, not the actual shipping cost incurred by the business.
4. **Delivery Analysis:** On-time delivery calculations exclude delivered orders with missing actual or estimated delivery timestamps.
5. **Customer Retention:** Customer identity is analyzed using `customer_unique_id` rather than individual order-level customer IDs.
6. **Reviews:** Review records are not guaranteed to be unique by review ID. Duplicate review IDs were investigated and records were retained.
7. **Missing Data:** Missing product metadata and delivery timestamps were handled according to their analytical meaning rather than indiscriminately replaced.
8. **Delivery and Satisfaction:** The relationship between delivery delays and review scores is an observed association, not proof of causation.

## How to Reproduce the Project

### Prerequisites

Install the following:

- Python
- PostgreSQL
- DBeaver or another PostgreSQL client
- Jupyter Notebook
- Power BI Desktop
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/Ecommerce-Business-Intelligence.git

cd Ecommerce-Business-Intelligence
```

### Step 2: Download the Dataset

Download the Olist dataset from Kaggle:

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Extract the nine CSV files into:

```text
data/raw/
```

### Step 3: Set Up Python

Create and activate a virtual environment:

```bash
python -m venv .venv
```

On Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

Install the required libraries:

```bash
pip install pandas numpy matplotlib seaborn sqlalchemy "psycopg[binary]" jupyter ipykernel
```

### Step 4: Run the Notebooks

Run the notebooks in the following order:

1. `01_dataset_exploration.ipynb`
2. `02_data_cleaning.ipynb`
3. `03_python_eda.ipynb`

The cleaning notebook generates processed datasets in `data/processed/`.

### Step 5: Set Up PostgreSQL

1. Create a database named `ecommerce_bi`.
2. Create the required tables.
3. Import the processed datasets.
4. Configure primary keys and foreign keys as documented in the SQL analysis workflow.

Update the PostgreSQL connection credentials in the Python notebook before running database-dependent cells. Do not commit passwords or credentials.

### Step 6: Execute SQL Analysis

Open the SQL scripts in the `sql/` directory and execute them against the `ecommerce_bi` database.

### Step 7: Open the Power BI Dashboard

Open:

```text
powerbi/Ecommerce_Business_Intelligence.pbix
```

If necessary, configure the PostgreSQL connection for your local environment.

## Future Improvements

Potential extensions to this project include:

- Building a more comprehensive SQL analytics layer.
- Developing automated data pipelines.
- Implementing incremental data loading.
- Migrating the analytical workflow to Azure Databricks.
- Using PySpark for large-scale data processing.
- Creating automated reporting and data quality checks.
- Extending customer retention and cohort analysis.
- Integrating additional datasets for profitability analysis.

## Author

**Ankit Kumar**

B.Tech — Computer Science & Engineering (Artificial Intelligence)

Interested in Data Engineering, Business Intelligence, and AI Engineering.

GitHub: [Your GitHub Profile](https://github.com/Ankitji001)

LinkedIn: [Your LinkedIn Profile](www.linkedin.com/in/ankit-kumar-b61937299)

## Dataset Attribution & License

Dataset: Brazilian E-Commerce Public Dataset by Olist.

Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset is distributed under the **CC BY-NC-SA 4.0** license. Appropriate attribution is required, and the non-commercial and share-alike conditions must be respected.

This project is intended for educational and portfolio purposes.

---

**If you find this project useful, consider giving the repository a star.**
