-- we want to only use the following columns from the elist_Data_modelling.stg_orders table:
  -- order_id, user_id, purchase_ts, product_name, marketing_cahnnel, usd_price

select
  order_id,
  user_id,
  purchase_ts,
  product_name,
  marketing_channel,
  usd_price,
  country_code
from {{ source('elist_data_modelling','stg_orders') }}