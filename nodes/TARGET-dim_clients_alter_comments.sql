@id("50cc2676-0f3e-4539-9310-854f6e408216")
@nodeType("SQLDimension")
@description("Dimension node")
SELECT
    `client_id`                          AS `client_id`          @id("7b25e2") @isBusinessKey,
    `client_name`                        AS `client_name`        @id("32fb87") @description("name col"),
    `email`                              AS `email`              @id("aaef96"),
    `region`                             AS `region`             @id("9bea85"),
    `update_time`                        AS `update_time`        @id("31393c"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_CREATE_DATE` @id("8ee323") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_UPDATE_DATE` @id("1a0ae5") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`