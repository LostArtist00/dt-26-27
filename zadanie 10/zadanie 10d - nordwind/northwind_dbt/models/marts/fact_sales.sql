SELECT
    od.order_detail_id,
    o.order_id,

    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_key,

    o.customer_id,
    o.employee_id,
    o.shipper_id,
    od.product_id,

    od.quantity,
    p.price AS unit_price,

    od.quantity * p.price AS total_sales

FROM {{ ref('stg_orderdetails') }} od

JOIN {{ ref('stg_orders') }} o
    ON od.order_id = o.order_id

JOIN {{ ref('stg_products') }} p
    ON od.product_id = p.product_id