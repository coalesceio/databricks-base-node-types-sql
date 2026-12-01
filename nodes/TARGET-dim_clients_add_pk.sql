@id("f8144a35-2cfe-472c-adcf-ce6a4c3da751")
@nodeType("SQLDimension")
SELECT
    `client_id`                            AS `client_id`          @id("1e0124") @isBusinessKey,
    `client_name`                          AS `client_name`        @id("88e9c1") @primaryKey(1),
    `email`                                AS `email`              @id("8fe305")@primaryKey(2),
    `region`                               AS `region`             @id("5e6db8") @clusterKey(1),
    `update_time`                          AS `update_time`        @id("02527c"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)   AS `SYSTEM_CREATE_DATE` @id("37939b") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)   AS `SYSTEM_UPDATE_DATE` @id("eb81d4") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`
WHERE `client_id` IS NOT NULL