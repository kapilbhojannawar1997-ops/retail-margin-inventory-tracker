# Retail Margin & Inventory Tracker

## Overview
This repository provides an automated analytics solution for monitoring retail sales performance, profit margins, product profitability, and inventory stock level replenishment triggers. Built with SQL, Python, and Power BI/Excel dashboard integrations, it helps retail operations optimize inventory turnover and prevent stockouts.

## Key Features & Business Metrics
- **Gross Profit Margin (%)**: Calculated dynamically per SKU to identify top-performing and low-margin products.
- **Rolling Sales Velocity**: Tracks 7-day and 30-day moving average sales volume per SKU.
- **Automated Reorder Point Triggers**: Flags items where stock-on-hand drops below target buffer stock based on lead times and sales velocity.
- **Multi-Tool Integration**: Structured SQL queries feed data into Python data analysis scripts and visual dashboards in Power BI and Excel.

## Python ETL Pipeline

### Prerequisites
Install the required dependencies using pandas and numpy:
```bash
pip install pandas numpy
```

### Usage
Run the Python ETL pipeline script `src/margin_inventory_etl.py`:
```bash
python src/margin_inventory_etl.py
```

### Input and Output File Paths
- **Input File**: `data/sample_sku_sales.csv`
- **Output File**: `data/sku_margin_report.csv`
