@id("32fa32a1-587b-4274-b621-7f2e370167d4")
@nodeType("SQLDimension")
SELECT
    `client_id`                          AS `client_id`          @id("a75345") @isBusinessKey,
    `client_name`                        AS `client_name`        @id("940381") @clusterKey(1),
    `email`                              AS `email`              @id("4624bd") @clusterKey(2),
    `region`                             AS `region`             @id("c9f2f6"),
    `update_time`                        AS `update_time`        @id("fe6283"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_CREATE_DATE` @id("44fbec") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_UPDATE_DATE` @id("2ddaea") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`