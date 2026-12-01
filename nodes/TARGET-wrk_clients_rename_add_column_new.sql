@id("9ca1c024-c486-4b75-8c48-1ab405c2fe06")
@nodeType("SQLWork")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`,
     CURRENT_TIMESTAMP() AS `load_time`
FROM {{ ref('SRC', 'clients') }} `clients`
