{{
    config(
        materialized = 'view'
    )
}}
select
    ibitm::number   as item_id,
    trim(ibmcu::varchar)     as plant,
    trim(iblitm)    as item_number,
    trim(ibstkt)    as stocking_type,
    ibsafe::number  as safety_stock,
    _fivetran_synced as loaded_at
from {{ source('google_drive', 'F_4102') }}
