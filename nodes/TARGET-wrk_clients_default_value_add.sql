@id("e896f69d-3105-4e1c-9379-86301e28882c")
@nodeType("SQLWork")
SELECT
     `client_id` AS `client_id`,
     `client_name` AS `client_name`,
     `email` AS `email`,
     `region` AS `region` @defaultValue("'NA'"),
     `update_time` AS `update_time`
FROM {{ ref('SRC', 'clients') }} `clients`
