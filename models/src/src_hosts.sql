WITH raw_hosts AS(
SELECT * FROM {{ source ('airbnb','hosts')}} 
)

SELECT
  ID AS HOST_ID,
  NAME AS HOST_NAME,
  is_superhost,
  created_at,
  updated_at
FROM raw_hosts  
  