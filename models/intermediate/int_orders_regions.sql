-- lets pull all the data from stg_orders, 
-- join with stg_regions
-- add add the column region coming from the stg_regions table
{{ config(materialized='table') }}

select 
  o.*,
  r.* except (country_code)
from {{ ref('stg_orders') }} as o
left join {{ ref('stg_regions') }}   as r
  on o.country_code = r.country_code
