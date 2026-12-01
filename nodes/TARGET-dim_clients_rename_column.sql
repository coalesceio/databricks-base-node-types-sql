@id("571831e7-fa1b-46c5-95a7-0c8f7863b5a4")
@nodeType("SQLDimension")
SELECT
    `client_id`                          AS `client_id`          @id("aed231") @isBusinessKey,
    `client_name`                        AS `client_name`        @id("f3d96d"),
    `email`                              AS `email`              @id("15e711"),
    `region`                             AS `region_NEW`             @id("4db6db"),
    `update_time`                        AS `update_time`        @id("8df787"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_CREATE_DATE` @id("bf8741") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_UPDATE_DATE` @id("42984e") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`