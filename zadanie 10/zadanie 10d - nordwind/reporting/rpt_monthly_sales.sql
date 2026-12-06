SELECT
    DATE_TRUNC('month', d.date_day)::DATE AS month,
    TO_CHAR(d.date_day, 'YYYY-MM') AS month_label,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.quantity) AS total_quantity,
    SUM(f.total_sales)::NUMERIC(12, 2) AS total_sales
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_date') }} d
    ON f.date_key = d.date_key
GROUP BY
    DATE_TRUNC('month', d.date_day),
    TO_CHAR(d.date_day, 'YYYY-MM')
ORDER BY month