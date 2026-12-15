-- Ship-to locations: Address Book rows that hang under a sold-to customer.
{{
    config(
        materialized = 'table'
    )
}}
select
    s.address_number         as ship_to_id,
    s.name                   as ship_to_name,
    s.address_line_1, s.city, s.state, s.postal_code, s.country,
    s.parent_address_number  as customer_id,
    p.name                   as customer_name
from {{ ref('address_book') }} s
left join {{ ref('address_book') }} p on p.address_number = s.parent_address_number
where s.parent_address_number <> 0
