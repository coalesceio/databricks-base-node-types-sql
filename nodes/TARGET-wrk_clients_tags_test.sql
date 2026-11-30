@id("f372e9d4-2a1c-467a-b006-9fa98ce32a1d")
@nodeType("SQLWork")
@tag("PII1", "YES")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`