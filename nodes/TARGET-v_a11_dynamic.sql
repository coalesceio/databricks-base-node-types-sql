@id("aa087d0e-3f76-4f5f-8ba9-4ed6e16d1fc3")
@nodeType("735")
@materializationType("view")
@description("A11 - dynamic view: admins see every row and the real comment; everyone else gets the comment masked and no MIDDLE EAST row")
@tag("access", "dynamic")
SELECT
  `region`.`r_regionkey` AS `R_REGIONKEY` @description("Region key"),
  `region`.`r_name`      AS `R_NAME`      @description("Region name"),
  CASE
    WHEN is_account_group_member('admins') THEN `region`.`r_comment`
    ELSE '*** masked ***'
  END                    AS `R_COMMENT`   @description("Real comment for admins, masked for everyone else"),
  CAST(current_user() AS STRING)         AS `VIEWED_BY`   @description("User running the query")
FROM {{ ref("SRC", "region") }} `region`
WHERE is_account_group_member('admins')
   OR `region`.`r_name` <> 'MIDDLE EAST'
