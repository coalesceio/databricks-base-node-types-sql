@id("00038d0d-2f40-46e0-9838-fd1b66d6bcd9")
@nodeType("735")
@materializationType("view")
@description("View using every node and column annotation once")
@tag("cost_center", "finance")
@tag("domain", "geography")
@disableTests(false)
@tests("SELECT 1 FROM {{ ref('SRC', 'region') }} HAVING COUNT(*) = 0", true, "Before")
@tests("SELECT `R_REGIONKEY` FROM {{ this }} WHERE `R_NAME` IS NULL", true, "After")
SELECT
  `region`.`r_regionkey`                            AS `R_REGIONKEY`  @description("Region key") @not_null @uniqueness @min_max("0", "4") @min_value("0") @max_value("4") @inHash("REGION_HASH", 1),
  `region`.`r_name`                                 AS `R_NAME`       @description("Region name") @tag("pii", "none") @tag("sensitivity", "low") @empty @accepted_values("'AFRICA', 'AMERICA', 'ASIA'", "'EUROPE'") @accepted_values("'MIDDLE EAST'") @rejected_values("'TEST'", "'UNKNOWN'") @inHash("REGION_HASH", 2),
  `region`.`r_comment`                              AS `R_COMMENT`    @description("Region comment"),
  CAST({{ get_hash('REGION_HASH', 'SHA256') }} AS STRING) AS `REGION_HASH` @description("SHA256 of R_REGIONKEY || R_NAME"),
  CAST(current_date() AS DATE)                          AS `LOAD_DATE`    @description("Query date") @freshness(1, "DAY") @relative_time("<=", "LOAD_TS"),
  CAST(current_timestamp() AS TIMESTAMP)                AS `LOAD_TS`      @description("Query timestamp") @freshness(1, "HOUR")
FROM {{ ref("SRC", "region") }} `region`
