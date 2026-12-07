@id("da1b48dc-3478-4ba9-be90-5a0e6f8be572")
@nodeType("735")
@materializationType("table")
@description("A8 - NEGATIVE: materialization type table, expect Create to fail with Unsupported Materialization Type")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY`,
  `region`.`r_name`      AS `R_NAME`,
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
