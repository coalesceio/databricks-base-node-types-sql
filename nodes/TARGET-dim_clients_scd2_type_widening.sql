@id("9442ce91-8eb3-426d-8b9d-e2dacdea1699")
@nodeType("SQLDimension")
@tag("PII1", "YES")
SELECT
    CAST(0 AS BIGINT)                        AS `dim_clients_scd2_type_widening_KEY` @id("5cf392") @isSurrogateKey,
    CAST(`client_id` AS BIGINT)                 AS `client_id`                          @id("14da27") @isBusinessKey,
    `client_name`                            AS `client_name`                        @id("1de1af"),
    `email`                                  AS `email`                              @id("cdb67d") @isChangeTracking,
    `region`                                 AS `region`                             @id("e10d15") @isChangeTracking,
    `update_time`                            AS `update_time`                        @id("9cd6ff"),
    1                                        AS `SYSTEM_VERSION`                     @id("5854ea") @isSystemVersion,
    CAST('Y' AS STRING)                      AS `SYSTEM_CURRENT_FLAG`                @id("0cb119") @isSystemCurrentFlag,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)     AS `SYSTEM_CREATE_DATE`                 @id("c4fa80") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)     AS `SYSTEM_UPDATE_DATE`                 @id("90d8ce") @isSystemUpdateDate,
    CAST('2999-12-31 00:00:00' AS TIMESTAMP) AS `SYSTEM_END_DATE`                    @id("f41cf0") @isSystemEndDate
FROM {{ ref('SRC', 'clients') }} `clients`