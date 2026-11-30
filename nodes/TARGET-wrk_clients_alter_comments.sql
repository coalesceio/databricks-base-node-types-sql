@id("b5fd51c8-013f-4657-a50f-3bb380589b23")
@nodeType("SQLWork")
@description("Node and column description test")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name` @description("column description"),
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`