{{ config(
    materialized='incremental',
    unique_key='zip_prefix_key'
) }}

select
  geolocation_zip_code_prefix as zip_prefix_key,
  initcap(upper(geolocation_city)) as city,
  geolocation_state
from (
  select
    geolocation_zip_code_prefix,
    geolocation_city,
    geolocation_state,
    row_number() over (
      partition by geolocation_zip_code_prefix
    ) as rn
  from {{ ref("stg_geolocation") }}
) t
where rn = 1

{% if is_incremental() %}
  and geolocation_zip_code_prefix not in (select zip_prefix_key from {{ this }})
{% endif %}