select o.order_id, o.customer_id, o.product_id, o.order_date, o.quantity,
       o.quantity * p.unit_price as revenue
from {{ ref('silver_orders') }} o
left join {{ ref('silver_products') }} p using (product_id)
