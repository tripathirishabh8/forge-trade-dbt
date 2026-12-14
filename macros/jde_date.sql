{# JDE stores dates as Julian CYYDDD integers: 126001 = 2026-01-01. 0 or null = no date.
   A day number past 366 gives a date in the following year; the singular test assert_dates_plausible catches those. #}
{% macro jde_date(col) -%}
    case when coalesce({{ col }}::number, 0) = 0 then null
         else dateadd(day, mod({{ col }}::number, 1000) - 1, date_from_parts(1900 + floor({{ col }}::number / 1000), 1, 1))
    end
{%- endmacro %}
