@id("83d2f284-6c35-412a-8dbc-42dfd6ed6503")
@nodeType("735")
@materializationType("view")
@description("A12 - column names with spaces / mixed case (backtick quoting)")
SELECT
  `region`.`r_regionkey` AS `Region Key`  @tag("pii", "none"),
  `region`.`r_name`      AS `regionName`,
  `region`.`r_comment`   AS `Region-Comment`,
  `region`.`r_comment`   AS `Region-Comment_NEW`
FROM {{ ref("SRC", "region") }} `region`
