@id("c1a5fb91-6910-4139-9060-5263c2ae8b0c")
@nodeType("SQLWork")
@description("multiple annots and rename node")
SELECT
     `client_id` AS `client_id` @primaryKey(1) @tag("pii", "yes"),
     `client_name` AS `client_name`@partitionBy(1),
     `email` AS `email` @partitionBy(2),
     `region` AS `region` @notNull,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`
