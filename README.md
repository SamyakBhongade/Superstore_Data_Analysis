# 🛒 Superstore Data Analysis

A complete end-to-end data analysis project on the **Sample Superstore dataset**, covering data cleaning, exploratory data analysis (EDA), SQL-based querying, and visual insights — aimed at uncovering actionable business intelligence from retail sales data.

---

## 📁 Project Structure

```
sales-dashboard-project/
│
├── data/
│   ├── raw/
│   │   └── Superstore.csv              # Original raw dataset
│   └── processed/
│       └── superstore_cleaned.csv      # Cleaned & preprocessed dataset
│
├── notebooks/
│   ├── analysis.ipynb                  # Main EDA & analysis notebook
│   ├── chart1_monthly_revenue.png      # Monthly revenue trend
│   ├── chart2_region.png               # Sales by region
│   ├── chart3_profit_margin.png        # Profit margin analysis
│   └── chart4_subcategory.png          # Sales by sub-category
│
├── sql/
│   ├── Data_Analysis.sql               # SQL queries for business insights
│   └── load_data_mysql.py              # Script to load data into MySQL
│
├── dashboard/                          # (For future Power BI / Tableau dashboard)
│
└── README.md
```

---

## 📊 Key Analyses Performed

| Analysis | Description |
|---|---|
| 📅 Monthly Revenue Trend | Time-series analysis of revenue across months |
| 🌍 Sales by Region | Regional breakdown of total sales performance |
| 💰 Profit Margin Analysis | Category-wise profit margin comparison |
| 🛍️ Sub-category Performance | Top and bottom performing product sub-categories |

---

## 🧹 Data Cleaning Steps

- Removed duplicate records
- Handled missing/null values
- Standardized date formats
- Corrected data types for numerical columns
- Exported cleaned data to `data/processed/superstore_cleaned.csv`

---

## 🛠️ Tech Stack

| Tool | Purpose |
|---|---|
| **Python** | Data cleaning & EDA |
| **Pandas** | Data manipulation |
| **Matplotlib / Seaborn** | Data visualization |
| **Jupyter Notebook** | Interactive analysis |
| **MySQL** | SQL-based querying |
| **Power BI / Tableau** | Dashboard (planned) |

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/SamyakBhongade/Superstore_Data_Analysis.git
cd Superstore_Data_Analysis
```

### 2. Install Dependencies

```bash
pip install pandas matplotlib seaborn jupyter mysql-connector-python
```

### 3. Run the Notebook

```bash
jupyter notebook notebooks/analysis.ipynb
```

### 4. Load Data into MySQL (Optional)

Update the credentials in `sql/load_data_mysql.py`, then run:

```bash
python sql/load_data_mysql.py
```

### 5. Run SQL Queries

Use `sql/Data_Analysis.sql` in MySQL Workbench or any SQL client.

---

## 📈 Sample Visualizations

| Monthly Revenue | Regional Sales |
|---|---|
| ![Monthly Revenue](notebooks/chart1_monthly_revenue.png) | ![Region](notebooks/chart2_region.png) |

| Profit Margin | Sub-category Sales |
|---|---|
| ![Profit Margin](notebooks/chart3_profit_margin.png) | ![Sub-category](notebooks/chart4_subcategory.png) |

---

## 📌 Dataset

- **Source**: [Kaggle - Sample Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
- **Records**: ~9,994 rows
- **Features**: Order ID, Customer, Segment, Region, Category, Sub-Category, Sales, Quantity, Discount, Profit, etc.

---

## 👤 Author

**Samyak Bhongade**  
📧 [GitHub Profile](https://github.com/SamyakBhongade)

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
