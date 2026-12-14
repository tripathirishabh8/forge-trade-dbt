{{
    config(
        materialized = 'view'
    )
}}
select
    imitm::number                 as item_id,
    trim(imlitm)                  as item_number,
    trim(imdsc_1)                  as description,
    trim(imdsc_2)                  as description_2,
    trim(imsrp_1)                  as sales_category_code,
    trim(imstkt)                  as stocking_type,
    trim(imuom_1)                  as primary_uom,
    _fivetran_synced              as loaded_at
from {{ source('google_drive', 'F_4101') }}
