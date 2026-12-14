select
    aian8::number      as address_number,
    trim(aico)         as company,
    trim(aicrcd)       as currency,
    trim(aitrar)       as payment_terms,
    aiacl::number(14,2) as credit_limit,
    _fivetran_synced   as loaded_at
from {{ source('jde_address', 'F03012') }}
