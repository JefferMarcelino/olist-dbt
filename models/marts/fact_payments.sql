{{ config(
    materialized='incremental',
    unique_key='payment_key'
) }}

select
  p.order_id || '-' || p.payment_sequential as payment_key,
  p.order_id,
  p.payment_sequential,
  p.payment_type,
  p.payment_installments,
  p.payment_value,
  o.order_purchase_at
from {{ ref('stg_order_payments') }} p
join {{ ref('stg_orders') }} o
  on p.order_id = o.order_id

{% if is_incremental() %}
where o.order_purchase_at >= (select max(order_purchase_at) - interval '3 days' from {{ this }})
{% endif %}
