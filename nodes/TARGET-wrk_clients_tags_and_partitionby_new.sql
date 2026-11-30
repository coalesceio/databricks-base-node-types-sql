@id("c5fc5a19-9b0d-4417-a362-143014163272")
@nodeType("SQLWork")
@tag("pii1", "yes")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name` @partitionBy,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`