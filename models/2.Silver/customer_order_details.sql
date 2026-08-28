/*
{{ config(
    materialized='table',
    schema='SILVER_MRKT'
) }}
*/

SELECT
    -- Order details
    o.ORDER_ID,
    o.ORDER_DATE,
    UPPER(TRIM(o.ORDER_STATUS)) AS ORDER_STATUS,
    UPPER(TRIM(o.PAYMENT_METHOD)) AS PAYMENT_METHOD,

    -- Customer details
    c.CUSTOMER_ID,
    TRIM(c.CUSTOMER_NAME) AS CUSTOMER_NAME,
    LOWER(TRIM(c.EMAIL)) AS EMAIL,
    TRIM(c.CITY) AS CITY,
    TRIM(c.STATE) AS STATE,
    TRIM(c.COUNTRY) AS COUNTRY,
    c.CREATED_DATE AS CUSTOMER_CREATED_DATE,

    -- Order item details
    oi.ORDER_ITEM_ID,
    oi.PRODUCT_ID,
    oi.QUANTITY,
    oi.UNIT_PRICE,

    -- Product details
    TRIM(p.PRODUCT_NAME) AS PRODUCT_NAME,
    TRIM(p.CATEGORY) AS CATEGORY,
    TRIM(p.SUPPLIER) AS SUPPLIER,

    -- Derived business column
    oi.QUANTITY * oi.UNIT_PRICE AS LINE_AMOUNT

FROM {{ source('marketing_sources', 'raw_orders') }} o

INNER JOIN {{ source('marketing_sources', 'raw_customers') }} c
    ON o.CUSTOMER_ID = c.CUSTOMER_ID

INNER JOIN {{ source('marketing_sources', 'raw_order_items') }} oi
    ON o.ORDER_ID = oi.ORDER_ID

INNER JOIN {{ source('marketing_sources', 'raw_products') }} p
    ON oi.PRODUCT_ID = p.PRODUCT_ID