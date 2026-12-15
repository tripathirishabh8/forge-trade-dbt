{{
    config(
        materialized = 'table'
    )
}}
select
    i.item_id,
    i.item_number,
    i.description,
    i.sales_category_code,
    coalesce(c.description, 'Unclassified')    as category,
    coalesce(c.category_group, 'Unclassified') as category_group,
    i.primary_uom,
    i.stocking_type
from {{ ref('items') }} i
left join {{ ref('udc_sales_category') }} c on c.code = i.sales_category_code
