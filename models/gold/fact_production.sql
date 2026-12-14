select batch_id, product_id, supplier_id, produced_on, produced_units, rejected_units,
       rejected_units / nullif(produced_units, 0) as reject_rate
from {{ ref('silver_production_batches') }}
