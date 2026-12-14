-- The invoice ledger (F03B11) should equal the sum of the order lines billed on it (F4211).
select i.invoice_number, i.gross_amount, l.line_total
from {{ ref('fact_invoice') }} i
join (select invoice_number, sum(extended_amount) as line_total from {{ ref('fact_sales_order_line') }} where invoice_number is not null group by 1) l
  on l.invoice_number = i.invoice_number
where abs(i.gross_amount - l.line_total) > 0.05
