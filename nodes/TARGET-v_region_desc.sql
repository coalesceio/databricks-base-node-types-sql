@id("cc471c29-d907-4bb6-8dc6-1cabcf1af639")
@nodeType("735")
@materializationType("view")
@description("View test node")
SELECT
    `region`.`r_regionkey` AS `r_regionkey`,
    `region`.`r_name` AS `r_name`,
    `region`.`r_comment` AS `r_comment`
FROM {{ ref('SRC', 'region') }} `region`