# Sales & Business KPI Dashboard

An end-to-end data analytics project that demonstrates synthetic sales data generation, SQL-based analysis, KPI calculation, and interactive dashboard development using Power BI.

The project simulates a realistic business sales environment with regional performance differences, product category trends, profit calculations, and seasonal sales behavior.

---

## 🛠️ Technology Stack

- **Python**: Data generation using `pandas` and `faker`
- **CSV**: Raw dataset storage
- **SQL**: Data cleaning, transformation, and KPI analysis
- **Power BI**: Interactive dashboard and DAX measures
- **Git & GitHub**: Version control and project documentation

---

## 📊 Project Overview

This project follows a complete analytics workflow:

1. Generate synthetic sales data using Python
2. Store the generated dataset as a CSV file
3. Use SQL scripts for cleaning, transformation, and analytical queries
4. Build DAX measures for business KPIs
5. Create an interactive Power BI dashboard for executive-level insights

---

## 🧱 Project Architecture

### 1. Data Generation

The dataset is generated using `generate_data.py`, which creates 2,500 synthetic sales records.

The script includes:

- Unique order IDs
- Random customer names
- Regional sales distribution
- Product categories
- Unit price, cost, quantity, and profit calculations
- Q4 sales seasonality
- Intentional underperformance in the South region

### 2. SQL Analysis

The `sql/` folder contains scripts for:

- Table creation
- Data cleaning
- KPI calculation
- Monthly trend analysis
- Regional performance analysis
- Product/category analysis

The SQL scripts are written in a standard SQL style and can be adapted for PostgreSQL, MySQL, or SQL Server with minor syntax changes if needed.

### 3. Power BI Dashboard

The Power BI dashboard includes:

- Total Revenue
- Total Profit
- Profit Margin %
- Average Order Value
- Total Orders
- Revenue by Region
- Orders by Category
- Monthly Revenue and Profit Trends

---

## 📌 Key Metrics

| Metric | Value |
|---|---:|
| Total Revenue | 929.93K |
| Total Profit | 361.58K |
| Profit Margin | 38.9% |
| Average Order Value | 1.23K |

---

## 🔍 Business Insights

- Q4 shows stronger sales activity due to simulated seasonal demand.
- The South region underperforms compared to North, East, and West because of lower order quantities.
- Electronics contributes strongly to revenue because of higher unit prices.
- Profit margin remains healthy at approximately 39%.
- Regional revenue distribution highlights clear performance gaps useful for business planning.

---

## 📸 Dashboard Preview

![Dashboard Overview](screenshots/dashboard_overview.png)

---

## 📁 Repository Structure

```text
├── data/
│   └── raw_sales_data.csv
├── docs/
│   └── project_spec.md
├── powerbi/
│   ├── sales_kpi_dashboard.pbix
│   └── dax_measures.txt
├── screenshots/
│   └── dashboard_overview.png
├── sql/
│   ├── create_tables.sql
│   ├── data_cleaning.sql
│   ├── kpi_queries.sql
│   ├── monthly_trends.sql
│   ├── product_analysis.sql
│   └── regional_analysis.sql
├── generate_data.py
└── README.md
```

---

## 🚀 How to Run

### 1. Clone the repository
```bash
git clone <your-repository-url>
cd sales-business-kpi-dashboard
```

### 2. Install Python dependencies
```bash
pip install pandas faker
```

### 3. Generate the dataset
```bash
python generate_data.py
```
This creates:
`data/raw_sales_data.csv`

### 4. Run SQL scripts

Use the SQL files inside the `sql/` folder to create tables, clean data, and run analytical queries.

Recommended order:
1. `create_tables.sql`
2. `data_cleaning.sql`
3. `kpi_queries.sql`
4. `monthly_trends.sql`
5. `regional_analysis.sql`
6. `product_analysis.sql`

### 5. Open Power BI
- Open Power BI Desktop
- Import `data/raw_sales_data.csv`
- Add the DAX measures from `powerbi/dax_measures.txt`
- Build or open the dashboard file from the `powerbi/` folder

---

## 📈 Dashboard Features
- Executive KPI cards
- Regional revenue comparison
- Product category breakdown
- Monthly revenue and profit trends
- Interactive filtering by date, region, and category

---

## 🎯 Project Outcome

This project demonstrates the ability to build a complete analytics workflow from data generation to business insight delivery. It is suitable for showcasing skills in Python, SQL, Power BI, DAX, and business analytics.
