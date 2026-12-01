@id("52722471-4712-496c-b5dd-09f4d63b767e")
@nodeType("SQLWork")
@description("Orders pipeline - work table: lineitem joined to orders, one row per order line with net and tax amounts!!!!")
@writeMode("truncateInsert")
@tag("PII12", "YES")
SELECT
    `lineitem`.`l_orderkey`                                                         AS `l_orderkey`     @id("423a47") @description("Order key - identifies the order this line belongs to") @not_null @partitionBy,
    CAST(`lineitem`.`l_linenumber` AS BIGINT)                                                       AS `l_linenumber`   @id("4ff4a3") @tag("PII12", "YES") @description("Line number within the order; with l_orderkey forms the order line grain") @not_null,
    `orders`.`o_custkey`                                                            AS `o_custkey`      @id("102780") @tag("PII12", "YES") @description("Customer key of the customer who placed the order"),
    `lineitem`.`l_partkey`                                                          AS `l_partkey`      @id("182ad8") @description("Part key of the item ordered on this line") @not_null,
    `lineitem`.`l_suppkey`                                                          AS `l_suppkey`      @id("7e6613") @description("Supplier key of the supplier fulfilling this line") @not_null,
    `orders`.`o_orderdate`                                                          AS `o_orderdate1`    @id("4314c3") @description("Date the order was placed"),
    `orders`.`o_orderstatus`                                                        AS `o_orderstatus`  @id("2cc865") @description("Order status code (F = fulfilled, O = open, P = partially fulfilled)"),
    `lineitem`.`l_shipdate`                                                         AS `l_shipdate`     @id("182196") @description("Date the line item was shipped"),
    `lineitem`.`l_quantity`                                                         AS `l_quantity`     @id("727693") @description("Quantity of the part ordered on this line"),
    CAST(`lineitem`.`l_extendedprice` * (1 - `lineitem`.`l_discount`) AS DECIMAL(18,2)) AS `net_amount` @id("c8e4c1") @description("Net line amount: extended price after discount, l_extendedprice * (1 - l_discount)"),
    CAST(`lineitem`.`l_extendedprice` * (1 - `lineitem`.`l_discount`) * `lineitem`.`l_tax` AS DECIMAL(18,2)) AS `tax_amount` @id("11e595") @description("Tax on the line: net amount multiplied by the tax rate, l_extendedprice * (1 - l_discount) * l_tax")
FROM {{ ref('SRC2', 'lineitem') }} `lineitem`
INNER JOIN {{ ref('SRC2', 'orders') }} `orders`
    ON `lineitem`.`l_orderkey` = `orders`.`o_orderkey`
