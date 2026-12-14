select
    ibitm::number   as item_id,
    trim(ibmcu)     as plant,
    trim(iblitm)    as item_number,
    trim(ibstkt)    as stocking_type,
    ibsafe::number  as safety_stock,
    _fivetran_synced as loaded_at
from {{ source('jde_item', 'F4102') }}
