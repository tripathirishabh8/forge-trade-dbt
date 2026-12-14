{{
    config(
        materialized = 'view'
    )
}}
select
    shdoco::number                 as order_number,
    trim(shdcto)                   as order_type,
    trim(shkcoo)                   as order_company,
    shan_8::number                  as sold_to_number,
    shshan::number                 as ship_to_number,
    trim(shmcu::varchar)                    as plant,
    {{ jde_date('shtrdj') }}       as order_date,
    {{ jde_date('shdrqj') }}       as requested_date,
    trim(shcrcd)                   as currency,
    _fivetran_synced               as loaded_at
from {{ source('google_drive', 'F_4201') }}
