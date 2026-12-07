@id("b6e28749-d9c0-49fa-873f-ca6bcd92ec86")
@nodeType("735")
@description("A9 - NEGATIVE: no @materializationType, expect Create to fail (falls back to table)")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY`,
  `region`.`r_name`      AS `R_NAME`,
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
