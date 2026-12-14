select shipment_id, order_id, warehouse, ship_date::date as ship_date, delivered_date::date as delivered_date, status,
       _fivetran_synced as loaded_at
from {{ source('bronze_shipments', 'shipments') }}
