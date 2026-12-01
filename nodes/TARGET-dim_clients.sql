@id("82aa000f-fbc0-41f6-ad5d-5fa65275f12a")
@nodeType("SQLDimension")
SELECT
    CAST(0 AS BIGINT)                        AS `dim_clients_KEY`     @id("c0af84") @isSurrogateKey,
    `client_id`                              AS `client_id`           @id("d11260")@isBusinessKey,
    `client_name`                            AS `client_name`         @id("d2224f"),
    `email`                                  AS `email`               @id("1fde8e"),
    `region`                                 AS `region`              @id("5c94dc"),
    `update_time`                            AS `update_time`         @id("238114"),
    1                                        AS `SYSTEM_VERSION`      @id("3db1d5") @isSystemVersion,
    CAST('Y' AS STRING)                      AS `SYSTEM_CURRENT_FLAG` @id("21386d") @isSystemCurrentFlag,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)     AS `SYSTEM_CREATE_DATE`  @id("4f6aa8") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)     AS `SYSTEM_UPDATE_DATE`  @id("59ecca") @isSystemUpdateDate,
    CAST('2999-12-31 00:00:00' AS TIMESTAMP) AS `SYSTEM_END_DATE`     @id("acba0c") @isSystemEndDate
FROM {{ ref('SRC', 'clients') }} `clients`