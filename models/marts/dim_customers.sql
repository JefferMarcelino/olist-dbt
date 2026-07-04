{{ config(
    materialized='incremental',
    unique_key='customer_id'
) }}

select distinct
  customer_id,
  customer_zip_code_prefix as zip_prefix_key
from {{ ref("stg_customers") }}

{% if is_incremental() %}
where customer_id not in (select customer_id from {{ this }})
{% endif %}