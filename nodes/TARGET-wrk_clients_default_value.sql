@id("c1a5fb91-6910-4139-9060-5263c2ae8b0c")
@nodeType("SQLWork")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region` @defaultValue("'UNKNOWN'"),
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`
