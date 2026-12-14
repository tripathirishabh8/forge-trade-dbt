select product_id, product_name, category, unit_price::number(10, 2) as unit_price, _fivetran_synced as loaded_at
from {{ source('bronze_products', 'products') }}
