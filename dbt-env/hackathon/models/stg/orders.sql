{{ config(materialized='incremental', schema='stg') }}

SELECT * FROM {{ source('base_schema', 'orders') }}