@id("affd8e76-22ab-4109-a191-9171b06e5a14")
@nodeType("735")
@materializationType("view")
SELECT
    `region`.`r_regionkey` AS `r_regionkey`,
    `region`.`r_name` AS `r_name`,
    `region`.`r_comment` AS `r_comment`
FROM {{ ref('SRC', 'region') }} `region`