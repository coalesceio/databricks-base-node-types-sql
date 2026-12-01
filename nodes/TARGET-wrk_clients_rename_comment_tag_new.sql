@id("35eac7fd-42af-4954-999f-ee222de22faf")
@nodeType("SQLWork")
@description("Rename with comment and tag test - changed")
@tag("env", "prod")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`
