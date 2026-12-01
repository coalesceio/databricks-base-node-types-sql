@id("0b935f18-e552-40c1-bc85-fa30e6776fb6")
@nodeType("SQLWork")
@tag("env", "dev")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name` @tag("pii", "yes"),
     `email` AS `email`,
     `region` AS `region` @partitionBy,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`
