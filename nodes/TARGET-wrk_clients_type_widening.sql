@id("e201c461-cd9d-454d-9a75-09254246b8d4")
@nodeType("SQLWork")
SELECT
     CAST(`client_id` AS BIGINT) AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`