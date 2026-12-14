select i.product_id, i.warehouse, i.on_hand, i.snapshot_date,
       i.on_hand * p.unit_price as stock_value
from {{ ref('silver_inventory') }} i
left join {{ ref('silver_products') }} p using (product_id)
