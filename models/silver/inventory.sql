select product_id, warehouse, on_hand::number as on_hand, snapshot_date::date as snapshot_date, _fivetran_synced as loaded_at
from {{ source('bronze_inventory', 'inventory') }}
