@id("546b6e3b-8647-47de-b24d-c8be927dc16f")
@nodeType("SQLWork")
@description("Multi-source work table - UNION / UNION ALL: customers and suppliers stacked into one party list (UNION ALL), enriched with a de-duplicated nation list combined from SRC.nation and SRC2.nation (UNION)")
@writeMode("truncateInsert")
@tag("PII12", "YES")
WITH `ALL_NATIONS` AS (
    SELECT `n_nationkey`, `n_name`, `n_regionkey`
    FROM {{ ref('SRC', 'nation') }}
    UNION
    SELECT `n_nationkey`, `n_name`, `n_regionkey`
    FROM {{ ref('SRC2', 'nation') }}
),
`NATIONS` AS (
    SELECT *
    FROM `ALL_NATIONS`
    WHERE `n_nationkey` IS NOT NULL
    QUALIFY ROW_NUMBER() OVER (PARTITION BY `n_nationkey` ORDER BY `n_name`) = 1
),
`ALL_PARTIES` AS (
    SELECT
        'CUSTOMER'      AS `party_type`,
        `c_custkey`     AS `party_key`,
        `c_name`        AS `party_name`,
        `c_phone`       AS `party_phone`,
        `c_acctbal`     AS `party_acctbal`,
        `c_nationkey`   AS `party_nationkey`
    FROM {{ ref('SRC2', 'customer') }}
    UNION ALL
    SELECT
        'SUPPLIER'      AS `party_type`,
        `s_suppkey`     AS `party_key`,
        `s_name`        AS `party_name`,
        `s_phone`       AS `party_phone`,
        `s_acctbal`     AS `party_acctbal`,
        `s_nationkey`   AS `party_nationkey`
    FROM {{ ref('SRC2', 'supplier') }}
)
SELECT
    CAST(`p`.`party_type` AS STRING)                                         AS `party_type1`      @id("2dc7b7") @not_null @accepted_values("'CUSTOMER'") @accepted_values("'SUPPLIER'"),
    `p`.`party_key`                                                          AS `party_key`       @id("8071eb") @not_null @description("new"),
    CAST(COALESCE(NULLIF(TRIM(`p`.`party_name`), ''), 'UNKNOWN') AS STRING)  AS `party_name`      @id("cccfc5") @tag("PII12", "YES")
,
    CAST(`p`.`party_phone` AS STRING)                                        AS `party_phone`     @id("2fc3eb"),
    CAST(`p`.`party_acctbal` AS DECIMAL(18,2))                               AS `party_acctbal`   @id("a72421"),
    `p`.`party_nationkey`                                                    AS `party_nationkey` @id("14d8d2"),
    CAST(COALESCE(`n`.`n_name`, 'UNKNOWN') AS STRING)                        AS `n_name`          @id("7bac94"),
    `n`.`n_regionkey`                                                        AS `n_regionkey`     @id("550be3")
FROM `ALL_PARTIES` `p`
LEFT JOIN `NATIONS` `n`
    ON `p`.`party_nationkey` = `n`.`n_nationkey`
