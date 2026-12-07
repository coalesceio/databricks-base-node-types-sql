@id("ddab7702-8d5f-4d56-bf28-6e4671470673")
@nodeType("735")
@materializationType("view")
@description("A7 - @notNull / @defaultValue are ignored on a view: expect the Ignored Annotations warning")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY` @notNull,
  `region`.`r_name`      AS `R_NAME`      @defaultValue("'UNKNOWN'"),
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
