import pandas as pd
import numpy as np

df = pd.read_csv('data/sample_sku_sales.csv')

if 'unit_price' in df.columns and 'units_sold' in df.columns:
    df['revenue'] = df['units_sold'] * df['unit_price']
if 'unit_cost' in df.columns and 'units_sold' in df.columns:
    df['cogs'] = df['units_sold'] * df['unit_cost']

if 'revenue' in df.columns and 'cogs' in df.columns:
    df['gross_profit'] = df['revenue'] - df['cogs']
    df['gross_margin_pct'] = (df['gross_profit'] / df['revenue']) * 100.0

if 'units_sold_30d' in df.columns:
    df['daily_sales_velocity'] = df['units_sold_30d'] / 30.0
elif 'units_sold' in df.columns:
    df['daily_sales_velocity'] = df['units_sold'] / 30.0

stock_col = next((col for col in ['inventory_level', 'current_stock', 'stock_quantity', 'inventory', 'stock'] if col in df.columns), None)
if stock_col and 'daily_sales_velocity' in df.columns:
    df['days_of_supply'] = df[stock_col] / df['daily_sales_velocity']

if 'days_of_supply' in df.columns:
    df['reorder_status'] = np.where(df['days_of_supply'] <= 14, 'REORDER_NOW', 'HEALTHY')

df.to_csv('data/sku_margin_report.csv', index=False)
