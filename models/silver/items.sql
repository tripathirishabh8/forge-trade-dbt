select
    imitm::number                 as item_id,
    trim(imlitm)                  as item_number,
    trim(imdsc1)                  as description,
    trim(imdsc2)                  as description_2,
    trim(imsrp1)                  as sales_category_code,
    trim(imstkt)                  as stocking_type,
    trim(imuom1)                  as primary_uom,
    _fivetran_synced              as loaded_at
from {{ source('jde_item', 'F4101') }}
