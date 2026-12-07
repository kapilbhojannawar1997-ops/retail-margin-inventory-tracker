-- Retail Margin & Inventory Reorder Analysis Query

WITH daily_sales_velocity AS (
    SELECT 
        sku_id,
        sku_name,
        category,
        unit_cost,
        selling_price,
        stock_on_hand,
        units_sold,
        -- Gross Margin calculation
        (selling_price - unit_cost) AS unit_margin,
        ROUND(((selling_price - unit_cost) / selling_price) * 100, 2) AS gross_margin_percent,
        -- Total Revenue & Profit
        (units_sold * selling_price) AS total_revenue,
        (units_sold * (selling_price - unit_cost)) AS total_gross_profit,
        -- 7-Day & 30-Day Rolling Velocity Estimates
        ROUND(units_sold / 30.0, 2) AS avg_daily_sales_velocity
    FROM sample_sku_sales
),
reorder_logic AS (
    SELECT
        sku_id,
        sku_name,
        category,
        unit_cost,
        selling_price,
        gross_margin_percent,
        total_revenue,
        total_gross_profit,
        stock_on_hand,
        units_sold,
        avg_daily_sales_velocity,
        -- Estimated Days of Inventory Remaining
        CASE 
            WHEN avg_daily_sales_velocity > 0 THEN ROUND(stock_on_hand / avg_daily_sales_velocity, 1)
            ELSE 999.0
        END AS days_of_stock_remaining,
        -- Reorder Threshold (Minimum 14 days lead time + safety stock)
        ROUND(avg_daily_sales_velocity * 14, 0) AS reorder_threshold_units
    FROM daily_sales_velocity
)
SELECT 
    sku_id,
    sku_name,
    category,
    unit_cost,
    selling_price,
    gross_margin_percent,
    stock_on_hand,
    units_sold,
    avg_daily_sales_velocity,
    days_of_stock_remaining,
    reorder_threshold_units,
    CASE 
        WHEN stock_on_hand <= (reorder_threshold_units * 0.5) THEN 'CRITICAL - REORDER IMMEDIATELY'
        WHEN stock_on_hand <= reorder_threshold_units THEN 'WARNING - REORDER SOON'
        ELSE 'HEALTHY'
    END AS reorder_flag
FROM reorder_logic
ORDER BY gross_margin_percent DESC, days_of_stock_remaining ASC;
