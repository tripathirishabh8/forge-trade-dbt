select shipment_id, order_id, warehouse, ship_date, delivered_date, status,
       datediff('day', ship_date, delivered_date) as transit_days
from {{ ref('silver_shipments') }}
