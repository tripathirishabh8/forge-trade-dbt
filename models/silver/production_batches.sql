select batch_id, product_id, supplier_id, produced_units::number as produced_units, rejected_units::number as rejected_units,
       produced_on::date as produced_on, _fivetran_synced as loaded_at
from {{ source('bronze_production_batches', 'production_batches') }}
