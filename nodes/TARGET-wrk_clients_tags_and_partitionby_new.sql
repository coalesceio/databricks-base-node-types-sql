@id("c5fc5a19-9b0d-4417-a362-143014163272")
@nodeType("SQLWork")
@tag("pii1", "yes")
@description("multiple changes in one node")
SELECT
     `client_id` AS `client_id` @primaryKey(1) @description("ID column"),
     `client_name` AS `client_name` @notNull @partitionBy,
     `email` AS `email` @not_null,
     `region` AS `region`  @defaultValue("'A'"),
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`