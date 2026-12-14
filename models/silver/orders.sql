select order_id, customer_id, product_id, quantity::number as quantity, order_date::date as order_date, _fivetran_synced as loaded_at
from {{ source('bronze_orders', 'orders') }}
