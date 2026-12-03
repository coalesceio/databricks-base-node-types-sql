@id("80b73b47-d3e9-4786-8335-8b75f791aab0")
@nodeType("735")
@materializationType("view")
@tag("cost_center", "finance")
SELECT
    `region`.`r_regionkey` AS `r_regionkey`,
    `region`.`r_name` AS `r_name`,
    `region`.`r_comment` AS `r_comment`
FROM {{ ref('SRC', 'region') }} `region`