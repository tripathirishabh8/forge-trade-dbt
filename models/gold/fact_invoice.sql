{{
    config(
        materialized = 'table'
    )
}}
select
    i.invoice_number,
    i.order_number,
    i.sold_to_number                         as customer_id,
    i.invoice_date, i.due_date,
    i.gross_amount, i.open_amount, i.currency,
    i.open_amount > 0                        as is_open,
    greatest(datediff('day', i.due_date, current_date()), 0) * (i.open_amount > 0)::int as days_past_due
from {{ ref('invoices') }} i
