{{ config(materialized='table') }}

SELECT 1 as id, 'hello' as message