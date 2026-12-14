{{
    config(
        materialized = 'view'
    )
}}
select
    sddoco::number                 as order_number,
    trim(sddcto)                   as order_type,
    trim(sdkcoo)                   as order_company,
    sdlnid::number                 as line_id,
    sditm::number                  as item_id,
    trim(sdlitm)                   as item_number,
    sdan_8::number                  as sold_to_number,
    sdshan::number                 as ship_to_number,
    trim(sdmcu::varchar)                    as plant,
    sduorg::number(14,2)           as quantity_ordered,
    trim(sduom)                    as uom,
    sduprc::number(14,4)            as unit_price,
    sdaexp::number(14,2)           as extended_amount,
    trim(sdlttr::varchar)                   as last_status,
    trim(sdnxtr::varchar)                   as next_status,
    {{ jde_date('sdtrdj') }}       as order_date,
    {{ jde_date('sddrqj') }}       as requested_date,
    {{ jde_date('sdaddj') }}       as shipped_date,
    {{ jde_date('sdivd') }}        as invoice_date,
    nullif(sddoc::number, 0)       as invoice_number,
    nullif(trim(sddct), '')        as invoice_type,
    _fivetran_synced               as loaded_at
from {{ source('google_drive', 'F_4211') }}
