{{
    config(
        materialized = 'view'
    )
}}
-- F0101 with the current address from F0116 (latest effective date not in the future).
with current_address as (
    select *
    from {{ source('google_drive', 'F_0116') }}
    where {{ jde_date('aleftb') }} <= current_date()
    qualify row_number() over (partition by alan_8 order by aleftb desc) = 1
)
select
    a.aban_8::number            as address_number,
    trim(a.abalph)             as name,
    trim(a.abat_1)              as search_type,
    coalesce(a.aban_81, 0)::number as parent_address_number,
    trim(l.aladd_1)             as address_line_1,
    trim(l.alcty_1)             as city,
    trim(l.aladds)             as state,
    trim(l.aladdz::varchar)             as postal_code,
    trim(l.alctr)              as country,
    a._fivetran_synced         as loaded_at
from {{ source('google_drive', 'F_0101') }} a
left join current_address l on l.alan_8 = a.aban_8
