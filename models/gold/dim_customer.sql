-- Sold-to customers: Address Book rows with no parent, plus the customer master.
{{
    config(
        materialized = 'table'
    )
}}
select
    a.address_number   as customer_id,
    a.name             as customer_name,
    a.city, a.state, a.country,
    c.currency, c.payment_terms, c.credit_limit
from {{ ref('address_book') }} a
join {{ ref('customers') }} c on c.address_number = a.address_number
where a.parent_address_number = 0
