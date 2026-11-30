@id("831b2cd3-c237-48ef-a788-dbac96e32ff3")
@nodeType("SQLWork")
@tag("pii1", "yes")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name` @tag("pii1", "no"),
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`