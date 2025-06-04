{% macro dev_conformed() %}
 
  {%- set env_schema        = target.schema -%}

  {% set sql %}
    alter schema HACKATHON.CONFORMED rename to HACKATHON.{{env_schema}}_CONFORMED;;

  {% endset %}
 
  {{ run_query(sql) }}
 
{% endmacro %}

