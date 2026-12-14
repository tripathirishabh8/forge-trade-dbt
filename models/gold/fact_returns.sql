select r.return_id, r.order_id, r.reason, r.refund_amount, r.return_date, o.customer_id
from {{ ref('silver_returns') }} r
left join {{ ref('silver_orders') }} o using (order_id)
