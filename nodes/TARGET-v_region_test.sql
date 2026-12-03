@id("f756c611-1d18-4663-9d9c-5b6e07a05b0e")
@nodeType("735")
@materializationType("view")
SELECT
    `region`.`r_regionkey` AS `r_regionkey`,
    `region`.`r_name` AS `r_name` @tag("pii", "email"),
    `region`.`r_comment` AS `r_comment`
FROM {{ ref('SRC', 'region') }} `region`