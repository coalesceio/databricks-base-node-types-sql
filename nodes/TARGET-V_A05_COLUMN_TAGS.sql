@id("ace47f20-27dd-4fff-9f21-a2ee98aeadfe")
@nodeType("735")
@materializationType("view")
@description("A5 - column-level tags on two columns (one column with two tags)")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY`,
  `region`.`r_name`      AS `R_NAME`      @tag("pii", "email"),
  `region`.`r_comment`   AS `R_COMMENT`   @tag("pii", "free_text") @tag("sensitivity", "low")
FROM {{ ref("SRC", "region") }} `region`
