{{
    config(
        materialized = 'table',
        schema = 'TRADE',
        alias = 'BRIDGE_TRADE_PROGRAM_OPERATOR'
    )
}}

SELECT
    TRADE_PROGRAM_KEY,
    TRADE_OPERATOR_KEY,
    A_DATASOURCE_ID
FROM {{ source('trade_staging', 'STG_CSV__PROGRAM_OPERATOR') }}
WHERE A_IS_CURRENT = 1
