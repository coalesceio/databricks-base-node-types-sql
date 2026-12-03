@id("04e76239-ce6e-47ee-9b5a-0d8bca13d1c2")
@nodeType("735")
@materializationType("view")
@description("Regions - plain view over the region source")
@tag("domain", "geography")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY` @description("Region key") @not_null @uniqueness,
  `region`.`r_name`      AS `R_NAME`      @description("Region name") @tag("pii", "none"),
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
