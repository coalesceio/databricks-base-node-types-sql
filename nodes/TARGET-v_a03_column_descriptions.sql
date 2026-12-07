@id("6cd85fc0-add5-465c-ac52-548aa96cba85")
@nodeType("735")
@materializationType("view")
@description("A3 - column comments come from the column descriptions")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY` @description("Region key"),
  `region`.`r_name`      AS `R_NAME`      @description("Region name - it's quoted correctly - changed"),
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
