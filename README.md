# Retail Margin & Inventory Tracker

## Overview
This repository provides an automated analytics solution for monitoring retail sales performance, profit margins, product profitability, and inventory stock level replenishment triggers. Built with SQL, Python, and Power BI/Excel dashboard integrations, it helps retail operations optimize inventory turnover and prevent stockouts.

## Key Features & Business Metrics
- **Gross Profit Margin (%)**: Calculated dynamically per SKU to identify top-performing and low-margin products.
- **Rolling Sales Velocity**: Tracks 7-day and 30-day moving average sales volume per SKU.
- **Automated Reorder Point Triggers**: Flags items where stock-on-hand drops below target buffer stock based on lead times and sales velocity.
- **Multi-Tool Integration**: Structured SQL queries feed data into Python data analysis scripts and visual dashboards in Power BI and Excel.

## Repository Structure
- `data/sample_sku_sales.csv`: Clean sample dataset containing SKU identifiers, unit costs, selling prices, units sold, and current stock on hand.
- `sql/margin_and_reorder_analysis.sql`: Production-grade SQL queries calculating profit margins, rolling sales velocity, and dynamic stock reorder flags.
- `README.md`: Project documentation and workflow architecture.

## Analytics & BI Workflow
1. **Data Extraction & Clean Up**: Standardize SKU sales, pricing, and stock levels from POS systems into normalized tables.
2. **SQL Processing**: Compute individual SKU gross margin percentages, revenue, total cost, and stock coverage days.
3. **Inventory Reorder Alert System**: Apply conditional logic (`stock_on_hand <= safety_stock + (daily_velocity * lead_time)`) to highlight SKUs requiring immediate PO generation.
4. **Dashboard Reporting**: Export aggregated summary metrics to Power BI and Excel for executive reporting.
