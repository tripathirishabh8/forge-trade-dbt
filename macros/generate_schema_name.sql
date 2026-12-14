{# Use the schema name exactly (SILVER, GOLD), not <target_schema>_SILVER. #}
{% macro generate_schema_name(custom_schema_name, node) -%}
    {{ custom_schema_name | trim if custom_schema_name else target.schema }}
{%- endmacro %}
