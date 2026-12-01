@id("e5827bb1-4af4-4dc2-932b-9f3584fac2d4")
@nodeType("SQLDimension")
@materializationType("view")
@description("Dimension view to test rename, comment and tag changes")
@tag("env", "prod")
SELECT
    `client_id`                          AS `client_id`          @id("74a1ba") @isBusinessKey,
    `client_name`                        AS `client_name`        @id("f37b8f"),
    `email`                              AS `email`              @id("75f010") @description("Client email"),
    `region`                             AS `region`             @id("483cab"),
    `update_time`                        AS `update_time`        @id("864067"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_CREATE_DATE` @id("175485") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_UPDATE_DATE` @id("696808") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`