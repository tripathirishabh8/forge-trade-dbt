{{
    config(
        materialized = 'table'
    )
}}
select
    l.order_number || '-' || l.order_type || '-' || l.line_id as order_line_key,
    l.order_number, l.order_type, l.line_id,
    l.item_id,
    l.sold_to_number            as customer_id,
    l.ship_to_number            as ship_to_id,
    l.plant,
    l.order_date, l.requested_date, l.shipped_date, l.invoice_date,
    l.quantity_ordered, l.uom, l.unit_price, l.extended_amount,
    l.last_status,
    s.description               as status_description,
    l.shipped_date is not null  as is_shipped,
    l.invoice_number is not null as is_invoiced,
    l.invoice_number,
    datediff('day', l.order_date, l.shipped_date)    as days_order_to_ship,
    datediff('day', l.requested_date, l.shipped_date) as days_late
from {{ ref('sales_order_lines') }} l
left join {{ ref('udc_order_status') }} s on s.status_code::varchar = l.last_status
