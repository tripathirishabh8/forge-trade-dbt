select l.order_line_key, l.invoice_number
from {{ ref('fact_sales_order_line') }} l
left join {{ ref('fact_invoice') }} i on i.invoice_number = l.invoice_number
where l.invoice_number is not null and i.invoice_number is null
