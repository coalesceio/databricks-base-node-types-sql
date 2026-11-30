@id("c98bcacd-8ea2-4b2c-9181-fc1afb9244c7")
@nodeType("SQLWork")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`@clusterKey(1),
     `region` AS `region` @clusterKey(2),
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`