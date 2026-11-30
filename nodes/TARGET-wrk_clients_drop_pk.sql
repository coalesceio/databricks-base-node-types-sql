@id("511a7444-9917-4df3-98d4-824cc76a437b")
@nodeType("SQLWork")
SELECT
     CAST(COALESCE(`client_id`, -1) AS INT) AS `client_id`,
     `client_name` AS `client_name` @defaultValue("'A'"),
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`