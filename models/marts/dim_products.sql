{{ config(
    materialized='incremental',
    unique_key='product_id'
) }}

select distinct
  product_id,
  product_category_name,
  product_category_name_en,
  product_photos_qty,
  product_weight_g,
  product_length_cm,
  product_height_cm,
  product_width_cm
from {{ ref("int_products") }}

{% if is_incremental() %}
where product_id not in (select product_id from {{ this }})
{% endif %}
