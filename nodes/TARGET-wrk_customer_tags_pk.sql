@id("0ddb8137-9d16-4591-b7f5-d0fb20d2ec2f")
@nodeType("SQLWork")
@description("Work table - tags and primaryKey: node-level tags on the table, column-level tags on c_phone and c_address, informational PRIMARY KEY on c_custkey")
@writeMode("truncateInsert")
@tag("PII12", "YES")
SELECT
    `customer`.`c_custkey`                                                       AS `c_custkey`    @id("6f52d6") @primaryKey(1) @notNull @uniqueness,
    CAST(COALESCE(NULLIF(TRIM(`customer`.`c_name`), ''), 'UNKNOWN') AS STRING)   AS `c_name`       @id("459b6c") @clusterKey(1),
    CAST(`customer`.`c_address` AS STRING)                                       AS `c_address`    @id("d6ec0b") ,
    CAST(`customer`.`c_phone` AS STRING)                                         AS `c_phone`      @id("28a1f9") ,
    `customer`.`c_nationkey`                                                     AS `c_nationkey`  @id("6037e7"),
    CAST(`customer`.`c_acctbal` AS DECIMAL)                                      AS `c_acctbal1`    @id("b41e7a"),
    CAST(`customer`.`c_mktsegment` AS STRING)                                    AS `c_mktsegment` @id("e9c25d")
FROM {{ ref('SRC2', 'customer') }} `customer`
