@id("fff32048-31d5-48cb-b833-bb25d752c716")
@nodeType("735")
@materializationType("view")
@description("A2 - view comment comes from the node description - changed")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY`,
  `region`.`r_name`      AS `R_NAME`,
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
