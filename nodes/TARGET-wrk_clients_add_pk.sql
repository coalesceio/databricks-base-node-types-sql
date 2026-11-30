@id("87710d9a-1fea-457c-b7c1-2b52105850b8")
@nodeType("SQLWork")
SELECT
     CAST(COALESCE(`client_id`, -1) AS INT) AS `client_id` @primaryKey(1),
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`