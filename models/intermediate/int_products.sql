select
  p.product_id,
  initcap(replace(p.product_category_name, '_', ' ')) as product_category_name,
  initcap(replace(t.product_category_name_english, '_', ' ')) as product_category_name_en,
  p.product_name_length,
  p.product_photos_qty,
  p.product_weight_g,
  p.product_length_cm,
  p.product_height_cm,
  p.product_width_cm
from {{ ref("stg_products") }} p
join {{ ref("stg_product_category_name_translation") }} t
  on lower(p.product_category_name) = lower(t.product_category_name)
