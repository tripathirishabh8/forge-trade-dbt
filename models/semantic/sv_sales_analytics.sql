{{ config(
    materialized='semantic_view'
) }}
{# Semantic layer over the Gold tables: business names, relationships and metrics in one Snowflake semantic view
   (AIOPS_DW_DB.SEMANTIC.SALES_ANALYTICS). Built by the semantic_view materialization in macros/semantic_view.sql.
   Needs CREATE SEMANTIC VIEW on the SEMANTIC schema for the dbt role (01_setup.sql). Semantic views are a recent
   Snowflake feature: check the syntax against your release.
   Try it: select * from semantic_view(AIOPS_DW_DB.SEMANTIC.SALES_ANALYTICS dimensions items.category metrics lines.total_sales); #}
  tables (
    lines     as {{ ref('fact_sales_order_line') }} primary key (order_line_key)
              comment = 'One row per sales order line (JDE F4211), with header dates and billing status',
    invoices  as {{ ref('fact_invoice') }}          primary key (invoice_number)
              comment = 'One row per customer invoice (JDE F03B11)',
    items     as {{ ref('dim_item') }}              primary key (item_id)
              comment = 'Item master (JDE F4101) with sales category',
    customers as {{ ref('dim_customer') }}          primary key (customer_id)
              comment = 'Sold-to customers (JDE F0101 + F03012)',
    ship_tos  as {{ ref('dim_ship_to') }}           primary key (ship_to_id)
              comment = 'Ship-to locations that sit under a sold-to customer'
  )

  relationships (
    lines_to_items     as lines    (item_id)     references items,
    lines_to_customers as lines    (customer_id) references customers,
    lines_to_ship_tos  as lines    (ship_to_id)  references ship_tos,
    invoices_to_customers as invoices (customer_id) references customers,
    ship_tos_to_customers as ship_tos (customer_id) references customers
  )

  facts (
    lines.line_amount      as extended_amount     comment = 'Extended price of the order line, in order currency',
    lines.units_ordered    as quantity_ordered,
    lines.line_count       as 1,
    lines.ship_delay_days  as days_late,
    invoices.invoice_amount as gross_amount,
    invoices.open_receivable as open_amount
  )

  dimensions (
    items.item_number        as item_number      with synonyms = ('SKU', 'product code'),
    items.item_description   as description      with synonyms = ('product', 'item name'),
    items.category           as category         with synonyms = ('product category', 'sales category'),
    items.category_group     as category_group,
    customers.customer_name  as customer_name    with synonyms = ('sold-to', 'account', 'customer'),
    customers.payment_terms  as payment_terms,
    ship_tos.ship_to_name    as ship_to_name     with synonyms = ('store', 'delivery location'),
    ship_tos.ship_to_state   as state            with synonyms = ('ship-to state'),
    lines.order_date         as order_date,
    lines.plant              as plant            with synonyms = ('manufacturing plant', 'branch'),
    lines.status             as status_description,
    lines.is_shipped         as is_shipped,
    lines.is_invoiced        as is_invoiced,
    invoices.invoice_date    as invoice_date,
    invoices.is_open         as is_open
  )

  metrics (
    lines.total_sales        as sum(lines.line_amount)     comment = 'Sum of order line amounts',
    lines.units_sold         as sum(lines.units_ordered),
    lines.order_line_count   as sum(lines.line_count),
    lines.avg_days_late      as avg(lines.ship_delay_days) comment = 'Average days shipped after the requested date',
    invoices.invoiced_amount as sum(invoices.invoice_amount),
    invoices.open_ar         as sum(invoices.open_receivable) comment = 'Open accounts receivable'
  )

  comment = 'Sales orders, shipments and invoices for the CPG demo (JD Edwards source)'
