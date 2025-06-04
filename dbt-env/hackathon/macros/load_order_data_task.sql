{% macro load_order_data_task() %}
 
  {% set sql %}
    create or replace task HACKATON.DBOBJECTS.LOAD_ORDER_DATA_1
	warehouse=COMPUTE_WH
	schedule='15 minute'
	as call hackaton.dbobjects.prc_load_orders_data();

  {% endset %}
 
  {{ run_query(sql) }}
 
{% endmacro %}

has context menu