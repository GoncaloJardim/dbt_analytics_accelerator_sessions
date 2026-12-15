select
    *
from {{ source('elist_data_modelling','stg_regions') }}