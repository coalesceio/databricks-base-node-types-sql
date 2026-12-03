@id("a557687f-962d-4849-8ba9-779ac4b2af6e")
@nodeType("735")
@materializationType("view")
@description("Regions - dynamic view: members of the admins group see every row and the real comment; everyone else gets the comment masked and no MIDDLE EAST row")
@tag("domain", "geography")
@tag("access", "dynamic")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY` @description("Region key"),
  `region`.`r_name`      AS `R_NAME`      @description("Region name"),
  CASE
    WHEN is_account_group_member('admins') THEN `region`.`r_comment`
    ELSE '*** masked ***'
  END                    AS `R_COMMENT`   @description("Real comment for admins, masked for everyone else"),
  current_user()         AS `VIEWED_BY`   @description("User running the query")
FROM {{ ref("SRC", "region") }} `region`
WHERE is_account_group_member('admins')
   OR `region`.`r_name` <> 'MIDDLE EAST'
