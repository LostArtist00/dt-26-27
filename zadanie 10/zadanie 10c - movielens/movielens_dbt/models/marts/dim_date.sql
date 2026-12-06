SELECT DISTINCT
    TO_CHAR(rated_at::DATE, 'YYYYMMDD')::INT AS date_id,
    rated_at::DATE AS rated_at,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week,
    TO_CHAR(rated_at, 'FMDay') AS day_name,
    EXTRACT(WEEK FROM rated_at)::INT AS week,
    TO_CHAR(rated_at, 'FMMonth') AS month_name,
    EXTRACT(QUARTER FROM rated_at)::INT AS quarter
FROM {{ ref('stg_ratings') }}
