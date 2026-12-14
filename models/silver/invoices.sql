{{
    config(
        materialized = 'view'
    )
}}
select
    rpdoc::number                  as invoice_number,
    trim(rpdct)                    as invoice_type,
    trim(rpkco)                    as invoice_company,
    rpan_8::number                  as sold_to_number,
    {{ jde_date('rpdivj') }}       as invoice_date,
    {{ jde_date('rpddj') }}        as due_date,
    rpag::number(14,2)             as gross_amount,
    rpaap::number(14,2)            as open_amount,
    trim(rpcrcd)                   as currency,
    trim(rppst)                    as pay_status,
    rpsdoc::number                 as order_number,
    trim(rpsdct)                   as order_type,
    _fivetran_synced               as loaded_at
from {{ source('google_drive', 'F_03_B_11') }}
