{{
    config(
        materialized= 'incremental',
        on_schema_change= 'fail'

    )
}}
WITH src_host AS (
    SELECT * FROM {{ref('src_hosts')}}
)
SELECT 
    host_id,
    NVL(
        host_name, 
        'anonymous'
    ) AS host_name,
    is_superhost,
    created_at,
    updated_at
FROM
    src_hosts
