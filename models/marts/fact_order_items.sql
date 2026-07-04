{{ config(
    materialized='incremental',
    unique_key='order_item_key'
) }}

select
  oi.order_id || '-' || oi.order_item_id as order_item_key,
  oi.order_id,
  oi.order_item_id,
  o.customer_id,
  oi.product_id,
  oi.seller_id,
  o.order_status,
  o.order_purchase_at,
  oi.price,
  oi.freight_value,
  (oi.price + oi.freight_value) as total_item_value
from {{ ref('stg_order_items') }} oi
left join {{ ref('stg_orders') }} o
  on oi.order_id = o.order_id

{% if is_incremental() %}
where o.order_purchase_at >= (select max(order_purchase_at) - interval '3 days' from {{ this }})
{% endif %}
