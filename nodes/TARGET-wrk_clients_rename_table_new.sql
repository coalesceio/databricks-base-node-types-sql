@id("5e257509-b548-4158-b04b-d312073a00bd")
@nodeType("SQLWork")
@description("Table to test a node rename")
@tag("pii1", "yes")
SELECT
     CAST(COALESCE(`client_id`, -1) AS INT) AS `client_id` @primaryKey(1),
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`