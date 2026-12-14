select customer_id, customer_name, region, segment from {{ ref('silver_customers') }}
