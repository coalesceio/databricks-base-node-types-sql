@id("ecb7bc46-3940-42f8-9b6a-73b90146013e")
@nodeType("SQLDimension")
SELECT
    CAST(`client_id` AS BIGINT)                            AS `client_id`          @id("4b4013") @isBusinessKey,
    `client_name`                          AS `client_name`        @id("d8e228"),
    `email`                                AS `email`              @id("314b5d"),
    `region`                               AS `region`             @id("6884af"),
    `update_time`                          AS `update_time`        @id("4c48ab"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)   AS `SYSTEM_CREATE_DATE` @id("6446d7") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)   AS `SYSTEM_UPDATE_DATE` @id("d0c127") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`
WHERE `client_id` IS NOT NULL