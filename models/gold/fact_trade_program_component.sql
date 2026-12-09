{{
    config(
        materialized = 'table',
        schema = 'TRADE',
        alias = 'FACT_TRADE_PROGRAM_COMPONENT'
    )
}}

SELECT
    TRADE_PROGRAM_KEY,
    COMPONENT_NUMBER,
    DISCOUNT_TYPE_CD,
    COMPONENT_NM,
    IS_FIXED_PRICE_IND,
    F_DETAIL_LINE_CNT,
    A_DATASOURCE_ID
FROM {{ source('trade_staging', 'INT_TRADE__PROGRAM_COMPONENT') }}
