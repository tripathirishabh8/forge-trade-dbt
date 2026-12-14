{# Custom materialization: the model body is the part of CREATE SEMANTIC VIEW after the name
   (tables, relationships, facts, dimensions, metrics, comment). dbt has no built-in semantic view type,
   so this runs `create or replace semantic view <model>` and returns the relation. #}
{% materialization semantic_view, adapter='snowflake' %}
  {%- set target_relation = this.incorporate(type='view') -%}

  {{ run_hooks(pre_hooks, inside_transaction=False) }}
  {{ run_hooks(pre_hooks, inside_transaction=True) }}

  {% call statement('main') -%}
    create or replace semantic view {{ target_relation }}
    {{ sql }}
  {%- endcall %}

  {{ run_hooks(post_hooks, inside_transaction=True) }}
  {{ adapter.commit() }}
  {{ run_hooks(post_hooks, inside_transaction=False) }}

  {{ return({'relations': [target_relation]}) }}
{% endmaterialization %}
