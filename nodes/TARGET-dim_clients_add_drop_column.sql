@id("d5df03d9-98d2-44c3-a00f-b7df2a69937b")
@nodeType("SQLDimension")
SELECT
    `client_id`                          AS `client_id`          @id("861ce3") @isBusinessKey,
    `client_name`                        AS `client_name`        @id("ec5f6c"),
    `email`                              AS `email`              @id("57deeb"),
    `region`                             AS `region`             @id("8d58e9"),
    `update_time`                        AS `update_time`        @id("234393"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_CREATE_DATE` @id("1690b6") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_UPDATE_DATE` @id("5b5b0a") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`