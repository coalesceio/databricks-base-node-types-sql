@id("7a6cd009-49ba-4792-92fa-b5f84a8b5a3d")
@nodeType("735")
@materializationType("view")
@description("A4 - three node-level tags")
@tag("cost_center", "finance")
@tag("domain", "geography")
@tag("owner", "data_team_new")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY`,
  `region`.`r_name`      AS `R_NAME`,
  `region`.`r_comment`   AS `R_COMMENT`
FROM {{ ref("SRC", "region") }} `region`
