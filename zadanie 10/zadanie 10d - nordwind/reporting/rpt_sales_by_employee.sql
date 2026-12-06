SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    COUNT(DISTINCT f.order_id) AS total_orders,
    SUM(f.quantity) AS total_quantity,
    SUM(f.total_sales)::NUMERIC(12, 2) AS total_sales
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_employee') }} e
    ON f.employee_id = e.employee_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name
ORDER BY total_sales DESC