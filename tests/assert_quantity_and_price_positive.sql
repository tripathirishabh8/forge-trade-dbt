select order_line_key, quantity_ordered, unit_price from {{ ref('fact_sales_order_line') }}
where quantity_ordered <= 0 or unit_price <= 0
