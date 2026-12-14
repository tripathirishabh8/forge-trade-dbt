select promo_id, product_id, discount_pct, start_date, end_date from {{ ref('silver_promotions') }}
