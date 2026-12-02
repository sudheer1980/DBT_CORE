{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'append'
        )
}}

with Flatten_Output as (
select
tx.hash_key,
tx.block_number,
tx.block_timestamp,
tx.is_coinbase,
f.value:address::STRING as ADDRESS,
f.value:value:: FLOAT AS VALUE
from {{ref('Stg_BTC_Incremtnal_Merge')}} tx,
LATERAL FLATTEN(input => outputs) f
where f.value:address is not null

{% if is_incremental() %}
    -- and is used here because there is where condition above
    and tx.BLOCK_TIMESTAMP >= (select max(BLOCK_TIMESTAMP) from {{ this }} )

{% endif %}
)

select 
hash_key,
block_number,
block_timestamp,
is_coinbase,
ADDRESS,
VALUE
from Flatten_Output



