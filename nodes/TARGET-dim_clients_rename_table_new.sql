@id("646d0692-d9dd-470d-af20-1267b00d4b1d")
@nodeType("SQLDimension")
@description("Dimension to test a node rename")
@tag("env", "dev")
SELECT
    `client_id`                            AS `client_id`          @id("3a2834") @isBusinessKey @primaryKey(1),
    `client_name`                          AS `client_name`        @id("26fcc6"),
    `email`                                AS `email`              @id("ba2a72") @description("Client email"),
    `region`                               AS `region`             @id("c8839f"),
    `update_time`                          AS `update_time`        @id("133b68"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)   AS `SYSTEM_CREATE_DATE` @id("190d3f") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)   AS `SYSTEM_UPDATE_DATE` @id("abab70") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`
WHERE `client_id` IS NOT NULL