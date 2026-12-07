@id("4837e07c-aaa0-4e97-8cca-b8756472af10")
@nodeType("735")
@materializationType("view")
@description("A10 - CTE + DISTINCT + self-join of region via two ref() calls")
WITH `named_regions` AS (
  SELECT `r_regionkey`, upper(`r_name`) AS `r_name_upper`
  FROM {{ ref("SRC", "region") }}
  WHERE `r_name` IS NOT NULL
)
SELECT DISTINCT
  `region`.`r_regionkey`        AS `R_REGIONKEY`,
  `nr`.`r_name_upper`           AS `R_NAME_UPPER`,
  `region`.`r_comment`          AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
INNER JOIN `named_regions` `nr`
  ON `region`.`r_regionkey` = `nr`.`r_regionkey`
  WHERE `region`.`r_regionkey` = 1 
