-- JDE Julian dates that don't make sense: before 2020, or after today.
select order_line_key, order_date from {{ ref('fact_sales_order_line') }}
where order_date < '2020-01-01' or order_date > current_date()
