{{ config(
    materialized='incremental',
    unique_key='seller_id'
) }}

select distinct
  seller_id,
  seller_zip_code_prefix as zip_prefix_key
from {{ ref("stg_sellers") }}

{% if is_incremental() %}
where seller_id not in (select seller_id from {{ this }})
{% endif %}