@id("0e1c845d-9179-42c8-97ac-a336f4f65dff")
@nodeType("SQLWork")
@description("Add column with comment and tag test - changed")
@tag("env", "prod")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`,
     CURRENT_TIMESTAMP() AS `load_time`
FROM {{ ref('SRC', 'clients') }} `clients`
