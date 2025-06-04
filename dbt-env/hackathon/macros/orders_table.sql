{% macro orders_table() %}

    {% set sql %}
    create or replace TABLE HACKATON.CONFORMED.ORDERS_2 (
        ORDER_ID NUMBER(38,0),
        USER_ID NUMBER(38,0),
        PRODUCT_ID NUMBER(38,0),
        QUANTITY NUMBER(38,0),
        TOTAL_PRICE NUMBER(38,2),
        ORDER_DATE DATE
    );
    
    {% endset %}
 
    {{ run_query(sql) }}

{% endmacro %}
