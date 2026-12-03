@id("694dc423-dd94-4c8c-8996-db7cf449da5e")
@nodeType("735")
@materializationType("view")
SELECT
    `region`.`r_regionkey` AS `r_regionkey`,
    `region`.`r_name` AS `r_name`,
    `region`.`r_comment` AS `r_comment`,
    UPPER(`region`.`r_comment`) AS `r_comment_new`
FROM {{ ref('SRC', 'region') }} `region`