@id("1f78d107-ac82-42da-89c3-0fcc9ff0cef5")
@nodeType("SQLWork")
@tag("env", "dev")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`
