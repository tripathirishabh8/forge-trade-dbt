select supplier_id, supplier_name, country, rating from {{ ref('silver_suppliers') }}
