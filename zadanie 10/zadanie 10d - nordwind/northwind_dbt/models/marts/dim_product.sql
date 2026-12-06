SELECT
    product_id,
    product_name,
    supplier_id,
    category_id,
    unit,
    price
FROM {{ ref('stg_products') }}