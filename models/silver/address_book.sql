-- F0101 with the current address from F0116 (latest effective date not in the future).
with current_address as (
    select *
    from {{ source('jde_address', 'F0116') }}
    where {{ jde_date('aleftb') }} <= current_date()
    qualify row_number() over (partition by alan8 order by aleftb desc) = 1
)
select
    a.aban8::number            as address_number,
    trim(a.abalph)             as name,
    trim(a.abat1)              as search_type,
    coalesce(a.aban81, 0)::number as parent_address_number,
    trim(l.aladd1)             as address_line_1,
    trim(l.alcty1)             as city,
    trim(l.aladds)             as state,
    trim(l.aladdz)             as postal_code,
    trim(l.alctr)              as country,
    a._fivetran_synced         as loaded_at
from {{ source('jde_address', 'F0101') }} a
left join current_address l on l.alan8 = a.aban8
