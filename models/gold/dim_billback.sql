-- Trace: R01-0001 to R01-0018
{{
    config(
        materialized = 'table',
        schema = 'TRADE',
        alias = 'DIM_BILLBACK'
    )
}}

SELECT
    'NONE'::VARCHAR          AS BILLBACK_KEY,
    'NONE'::VARCHAR          AS BB_PAYABLE_ID,
    'NONE'::VARCHAR          AS BILLBACK_NUMBER,
    NULL::DATE               AS BILLBACK_DATE,
    'NONE'::VARCHAR          AS BB_CREATED_BY_NM,
    NULL::DATE               AS BB_CREATED_DATE,
    'NONE'::VARCHAR          AS BB_APPROVED_BY_NM,
    NULL::DATE               AS BB_APPROVED_DATE,
    'NONE'::VARCHAR          AS BB_CLOSING_METHOD_DESC,
    'NONE'::VARCHAR          AS BB_STATUS_DESC,
    'NONE'::VARCHAR          AS PAYEE_TYPE_DESC,
    'NONE'::VARCHAR          AS BB_PAYEE_NUMBER,
    'NONE'::VARCHAR          AS PAYEE_NM,
    'NONE'::VARCHAR          AS VENDOR_NUMBER,
    'NONE'::VARCHAR          AS VENDOR_NM,
    'NONE'::VARCHAR          AS BB_REFERENCE_NUMBER,
    'NONE'::VARCHAR          AS CHECK_NUMBER,
    'N'::VARCHAR             AS IS_APPROVED_IND,
    'NONE'::VARCHAR          AS A_DATASOURCE_ID

UNION ALL

SELECT * FROM {{ source('trade_staging', 'INT_TRADE__BILLBACK') }}
