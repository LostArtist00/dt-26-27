SELECT
    employee_id,
    first_name,
    last_name,
    birth_date,
    notes
FROM {{ ref('stg_employees') }}