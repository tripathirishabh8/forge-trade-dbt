select supplier_id, supplier_name, country, rating::number as rating, _fivetran_synced as loaded_at
from {{ source('bronze_suppliers', 'suppliers') }}
