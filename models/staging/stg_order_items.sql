select
  order_id,
  order_item_id,
  product_id,
  seller_id,
  cast(shipping_limit_date as timestamp) as shipping_limit_at,
  cast(price as decimal) as price,
  cast(freight_value as decimal) as freight_value
from {{ source("raw", "olist_order_items_dataset") }}
