@id("2b7aba43-bafd-4195-a379-fe12cdc4c287")
@nodeType("SQLWork")
@tag("env", "dev")
@tag("owner", "data_team")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email` @tag("pii", "email"),
     `region` AS `region`,
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`