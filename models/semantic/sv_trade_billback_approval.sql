{{
    config(
        materialized = 'view',
        schema = 'TRADE_SEMANTIC',
        alias = 'SV_TRADE_BILLBACK_APPROVAL'
    )
}}

SELECT
    b.BB_APPROVED_BY_NM                         AS approver,
    p.PROGRAM_TITLE_DESC                        AS program_name,
    p.PROGRAM_GENERIC_TYPE_DESC                 AS program_type,
    pt.CORP_PARENT_NM                           AS corp_parent,
    DATE_TRUNC('month', b.BB_APPROVED_DATE)     AS approval_month,
    SUM(f.F_BB_APPROVED_AMT)                    AS bb_approved_amount,
    COUNT(DISTINCT f.BILLBACK_KEY)              AS bb_count,
    SUM(f.F_CHECK_BB_CNT) / NULLIF(SUM(f.F_BB_CNT), 0) AS check_pct
FROM {{ ref('fact_billback_payable') }} f
LEFT JOIN {{ ref('dim_billback') }} b
    ON f.BILLBACK_KEY = b.BILLBACK_KEY
LEFT JOIN {{ ref('dim_trade_program') }} p
    ON f.TRADE_PROGRAM_KEY = p.TRADE_PROGRAM_KEY
LEFT JOIN {{ ref('fact_billback_detail') }} fd
    ON f.BILLBACK_KEY = fd.BILLBACK_KEY
LEFT JOIN {{ ref('dim_trade_plan_to') }} pt
    ON fd.TRADE_PLAN_TO_KEY = pt.TRADE_PLAN_TO_KEY
WHERE b.IS_APPROVED_IND = 'Y'
GROUP BY
    b.BB_APPROVED_BY_NM,
    p.PROGRAM_TITLE_DESC,
    p.PROGRAM_GENERIC_TYPE_DESC,
    pt.CORP_PARENT_NM,
    DATE_TRUNC('month', b.BB_APPROVED_DATE)
