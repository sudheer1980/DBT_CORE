{{ config(materialized='table') }}
select HASH_KEY as TR_ID,
BLOCK_TIMESTAMP,
VALUE,
1 as contract_id
from {{ref('Stg_BTC_Contract')}}