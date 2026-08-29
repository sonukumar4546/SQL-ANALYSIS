WITH monthly_metrics AS (
    SELECT 
        YEAR(o.order_date) AS order_year,
        MONTH(o.order_date) AS order_month,
        ROUND(SUM((oi.quantity * oi.unit_price * (100 - oi.discount_pct)) / 100), 2) AS current_revenue
    FROM orders AS o
    INNER JOIN order_items AS oi 
        ON oi.order_id = o.order_id
    GROUP BY 
        YEAR(o.order_date), 
        MONTH(o.order_date)
)
SELECT 
    order_year,
    order_month,
    current_revenue,
    
    -- Previous Month Revenue (MoM)
    LAG(current_revenue, 1) OVER (
        ORDER BY order_year ASC, order_month ASC
    ) AS prev_month_revenue,
    
    -- MoM Growth %
    ROUND(
        (current_revenue - LAG(current_revenue, 1) OVER (ORDER BY order_year ASC, order_month ASC)) 
        / LAG(current_revenue, 1) OVER (ORDER BY order_year ASC, order_month ASC) * 100, 
        2
    ) AS mom_growth_pct,

    -- Same Month Prior Year (12-month lag for seasonality)
    LAG(current_revenue, 12) OVER (
        ORDER BY order_year ASC, order_month ASC
    ) AS same_month_prev_year,

    -- YoY Growth %
    ROUND(
        (current_revenue - LAG(current_revenue, 12) OVER (ORDER BY order_year ASC, order_month ASC)) 
        / LAG(current_revenue, 12) OVER (ORDER BY order_year ASC, order_month ASC) * 100, 
        2
    ) AS yoy_growth_pct

FROM monthly_metrics
ORDER BY 
    order_year ASC, 
    order_month ASC;
    
    
    
    
    
    
    
    
    
SET @payment_id_to_select = 20;
SELECT payments.*
    FROM payments
    WHERE payments.payment_id = @payment_id_to_select;