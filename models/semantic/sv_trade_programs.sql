{{
    config(
        materialized = 'view',
        schema = 'TRADE_SEMANTIC',
        alias = 'SV_TRADE_PROGRAMS'
    )
}}

SELECT
    p.PROGRAM_TITLE_DESC            AS program_name,
    p.PROGRAM_GENERIC_TYPE_DESC     AS program_type,
    p.PROGRAM_STATUS_DESC           AS program_status,
    p.PROGRAM_START_DATE,
    p.PROGRAM_END_DATE,
    p.DAYS_TO_EXPIRY,
    p.RESP_SALES_PERSON_NM,
    SUM(f.F_BB_APPROVED_AMT)        AS total_approved,
    COUNT(DISTINCT f.BILLBACK_KEY)  AS bb_count
FROM {{ ref('dim_trade_program') }} p
LEFT JOIN {{ ref('fact_billback_payable') }} f ON p.TRADE_PROGRAM_KEY = f.TRADE_PROGRAM_KEY
WHERE p.TRADE_PROGRAM_KEY != 'NONE'
GROUP BY
    p.PROGRAM_TITLE_DESC,
    p.PROGRAM_GENERIC_TYPE_DESC,
    p.PROGRAM_STATUS_DESC,
    p.PROGRAM_START_DATE,
    p.PROGRAM_END_DATE,
    p.DAYS_TO_EXPIRY,
    p.RESP_SALES_PERSON_NM
