@id("48f845e4-6be0-494a-80a9-1c4071dbcde7")
@nodeType("SQLWork")
@materializationType("view")
@description("View to test rename, comment and tag changes")
@tag("env", "dev")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email` @description("Client email"),
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`