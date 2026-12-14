select return_id, order_id, reason, refund_amount::number(10, 2) as refund_amount, return_date::date as return_date,
       _fivetran_synced as loaded_at
from {{ source('bronze_returns', 'returns') }}
