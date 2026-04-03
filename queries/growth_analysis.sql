-- Calculate Monthly Revenue Growth Rate
WITH monthly_revenue AS (
    SELECT 
        DATE_TRUNC('month', order_date)::date AS month,
        SUM(oi.unit_price * oi.quantity) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY 1
),
growth_calc AS (
    SELECT 
        month,
        revenue,
        -- الحصول على إيرادات الشهر السابق باستخدام LAG
        LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT 
    month,
    revenue,
    previous_month_revenue,
    -- معادلة حساب نسبة النمو
    ROUND(
        ((revenue - previous_month_revenue) / previous_month_revenue) * 100, 
    2) AS growth_rate_pct
FROM growth_calc;