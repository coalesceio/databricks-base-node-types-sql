@id("184b74e5-2609-4b1b-b5b1-70b870c57200")
@nodeType("735")
@materializationType("view")
@description("added column tags and node desciption")
SELECT
    `region`.`r_regionkey` AS `r_regionkey`,
    `region`.`r_name` AS `r_name` @tag("pii", "email"),
    `region`.`r_comment` AS `r_comment`
FROM {{ ref('SRC', 'region') }} `region`