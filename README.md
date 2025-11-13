#  Pandas vs SQL Performance Benchmark

##  Overview
This project compares the performance of **Pandas** and **PostgreSQL (SQL)** when manipulating data.  
It benchmarks **20 common operations** — filtering, grouping, aggregating, sorting — to measure execution time, visualize performance, and identify optimization strategies.

It’s both a **learning project** and a **mini-guide** for data engineers who want to understand when to use Pandas or SQL for efficient data processing.

---

##  Objective
- Measure and compare execution times for equivalent queries in Pandas and SQL.  
- Visualize results and highlight performance differences.  
- Provide clear insights for real-world use cases.  
- Create a clean, reproducible benchmark experiment.

---

##  Dataset

**Name:** Bank Marketing Dataset
  
**Source:** [janiobachmann/bank-marketing-dataset](https://github.com/janiobachmann/bank-marketing-dataset)  
**Reference:**  
> Moro et al., 2014 – *A Data-Driven Approach to Predict the Success of Bank Telemarketing*, Decision Support Systems, Elsevier, 62:22–31.

**Context:**  
The dataset represents a bank’s marketing campaign. The objective is to predict whether a client subscribes to a term deposit based on demographic and financial data.

**Columns:**
age, job, marital, education, default, balance, housing, loan,
contact, day, month, duration, campaign, pdays, previous,
poutcome, deposit





## ⚙️ Setup

### 1. Clone the Repository
```bash
git clone https://github.com/NinflasLeila/pandas-vs-sql-performance.git
cd pandas-vs-sql-performance

```

# ⚡ Benchmarking

Pandas Benchmark

Performed 20 data manipulation operations.

Each operation’s duration was recorded.

Results saved in results/pandas_benchmark.csv.

SQL Benchmark

Same operations executed in PostgreSQL terminal with \timing on.

Results saved in results/sql_benchmark.csv.




# 🧩 Insights

Pandas performs better on smaller datasets and chained operations in memory.

SQL scales better for large datasets and complex joins due to optimized query execution plans.

For analytical tasks, Pandas is more flexible; for production-scale querying, SQL remains more efficient.



# 🔍 Future Improvements

Add memory and CPU usage comparison.

Expand benchmarks with larger datasets.

Test with SQLite, MySQL, and DuckDB.

Deploy results to a simple Streamlit dashboard.




# 📁 Repository Structure

pandas-vs-sql-performance/
│
├── data/                      # Original dataset
├── results/                   # Benchmark results
│   ├── pandas_benchmark.csv
│   ├── sql_benchmark.csv
│
├── scripts/                   # Benchmark scripts
│   ├── pandas_benchmark.py
│   ├── sql_benchmark.sql
│
├── visualization/             # Charts and analysis
│   ├── benchmark_viz.ipynb
│
├── README.md                  # Project documentation
└── requirements.txt            # Python dependencies


# Author

👩‍💻 Laila Nineflas
Data Engineer & Big Data Enthusiast


✨ Keep shining, everyone!