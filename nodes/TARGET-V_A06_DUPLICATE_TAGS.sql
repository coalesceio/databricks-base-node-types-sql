@id("735eba4a-ccdd-4825-aa34-d53ebe5b0b0d")
@nodeType("735")
@materializationType("view")
@description("A6 - duplicate tag keys: expect a non-failing warning, last value wins (finance_v2 / second)")
@tag("cost_center", "finance")
@tag("cost_center", "finance_v2")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY`,
  `region`.`r_name`      AS `R_NAME`      @tag("pii", "first") @tag("pii", "second"),
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
