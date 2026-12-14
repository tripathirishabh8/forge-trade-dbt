select promo_id, product_id, discount_pct::number as discount_pct, start_date::date as start_date, end_date::date as end_date,
       _fivetran_synced as loaded_at
from {{ source('bronze_promotions', 'promotions') }}


