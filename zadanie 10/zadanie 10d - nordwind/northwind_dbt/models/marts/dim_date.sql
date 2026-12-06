WITH date_range AS (
    SELECT
        MIN(order_date)::DATE AS min_date,
        MAX(order_date)::DATE AS max_date
    FROM {{ ref('stg_orders') }}
),

calendar AS (
    SELECT
        generate_series(
            min_date,
            max_date,
            INTERVAL '1 day'
        )::DATE AS date_day
    FROM date_range
)

SELECT
    TO_CHAR(date_day, 'YYYYMMDD')::INT AS date_key,
    date_day,
    EXTRACT(YEAR FROM date_day)::INT AS year,
    EXTRACT(QUARTER FROM date_day)::INT AS quarter,
    EXTRACT(MONTH FROM date_day)::INT AS month,
    TO_CHAR(date_day, 'FMMonth') AS month_name,
    EXTRACT(DAY FROM date_day)::INT AS day,
    EXTRACT(DOW FROM date_day)::INT AS day_of_week,
    TO_CHAR(date_day, 'FMDay') AS day_name
FROM calendar