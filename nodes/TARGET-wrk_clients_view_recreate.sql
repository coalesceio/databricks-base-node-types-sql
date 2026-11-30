@id("9e59b2e4-316a-4f3c-bbe9-cab28849ebec")
@nodeType("SQLWork")
@materializationType("view")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`