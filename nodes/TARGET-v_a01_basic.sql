@id("255848e1-0f9d-4f41-815e-1f1d9f0e0f27")
@nodeType("735")
@materializationType("view")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY`,
  `region`.`r_name`      AS `R_NAME` @not_null,
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
