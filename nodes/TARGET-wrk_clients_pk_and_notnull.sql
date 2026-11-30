@id("6f3e7117-45ce-45f1-ba3d-28a8b753438f")
@nodeType("SQLWork")
SELECT
     `client_id` AS `client_id` @notNull @primaryKey(2),
     `client_name` AS `client_name`@primaryKey(1),
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`