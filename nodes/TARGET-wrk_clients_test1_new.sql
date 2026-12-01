@id("3a2c3f74-5e54-4fe2-bf91-8f62a23700b4")
@nodeType("SQLWork")
SELECT
     `client_id` AS `client_id` @primaryKey(1) @notNull,
     `client_name` AS `client_name` @partitionBy(1),
     `email` AS `email`@partitionBy(2),
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`