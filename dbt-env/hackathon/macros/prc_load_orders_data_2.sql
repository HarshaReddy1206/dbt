{% macro prc_load_orders_data_2() %}
 
    {% set sql %}
    CREATE OR REPLACE PROCEDURE HACKATON.DBOBJECTS.PRC_LOAD_ORDERS_DATA_2()
    RETURNS VARCHAR
    LANGUAGE SQL
    EXECUTE AS OWNER
    AS 
    $$
        begin
            copy into hackaton.stg.orders
            from @hackaton.dbobjects.csv_files
            pattern='.*order*.*'
            VALIDATION_MODE = RETURN_ERRORS;
        
            insert into hackaton.base.orders_error 
            (select
                rejected_record, file,row_start_line,column_name,error,current_Date as   processing_date
            from  table(result_scan(last_query_id())));
        
            copy into hackaton.base.orders
            from @hackaton.dbobjects.csv_files
            pattern='.*order*.*'
            on_error = continue;
        
            RETURN 'Data loaded';

        end;

    $$;
    {% endset %}

    {{ run_query(sql) }}

{% endmacro %}
