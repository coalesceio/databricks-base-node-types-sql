@id("c514966e-1293-46a2-940d-e9ca2f1830d9")
@nodeType("SQLDimension")
@tag("PII1", "YES")
@description("description test")
SELECT
    `client_id`                          AS `client_id`          @id("59b53c") @isBusinessKey,
    `client_name`                        AS `client_name`        @id("4998f4")@tag("PII1", "YES"),
    `email`                              AS `email`              @id("86a78e"),
    `region`                             AS `region`             @id("46a820"),
    `update_time`                        AS `update_time`        @id("1ab059"),
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_CREATE_DATE` @id("60ecf8") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP) AS `SYSTEM_UPDATE_DATE` @id("e420db") @isSystemUpdateDate
FROM {{ ref('SRC', 'clients') }} `clients`