{{ config(materialized='view') }}
select * 
from {{source('BTC','BTC')}}
