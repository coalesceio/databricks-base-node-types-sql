@id("a866c88a-8ef8-4013-8ff2-3681d033df8c")
@nodeType("SQLWork")
@tag("env", "dev")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region` @clusterKey(1),
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`
