select customer_id, customer_name, region, segment, _fivetran_synced as loaded_at
from {{ source('bronze_customers', 'customers') }}
