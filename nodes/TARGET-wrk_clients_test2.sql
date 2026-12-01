@id("190d1fea-4675-4aca-ace0-2e828fc6ff81")
@nodeType("SQLWork")
@description("test node")
@tag("pii1", "yes")
SELECT
     `client_id` AS `client_id` @description("id column"),
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`