{{ config(
    materialized='incremental',
    unique_key='order_id'
) }}

select
  order_id,
  customer_id,
  order_status,
  order_purchase_at,
  order_delivered_customer_at,
  order_estimated_delivery_date,
  order_delivered_customer_at::date - order_purchase_at::date as delivery_time_days,
  case
    when order_delivered_customer_at <= order_estimated_delivery_date then 1
    else 0
  end as on_time_delivery_flag
from {{ ref('stg_orders') }}

{% if is_incremental() %}
where order_purchase_at >= (select max(order_purchase_at) - interval '3 days' from {{ this }})
{% endif %}
