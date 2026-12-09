{{
    config(
        materialized = 'table',
        schema = 'TRADE',
        alias = 'DIM_TRADE_PLAN_TO'
    )
}}

SELECT
    'NONE'::VARCHAR  AS TRADE_PLAN_TO_KEY,
    'NONE'::VARCHAR  AS PLAN_TO_ID,
    'NONE'::VARCHAR  AS PLAN_TO_NUMBER,
    'NONE'::VARCHAR  AS PLAN_TO_NM,
    'NONE'::VARCHAR  AS CORPORATE_ID,
    'NONE'::VARCHAR  AS CORP_PARENT_NM,
    'NONE'::VARCHAR  AS A_DATASOURCE_ID

UNION ALL

SELECT * FROM {{ source('trade_staging', 'INT_TRADE__PLAN_TO') }}
