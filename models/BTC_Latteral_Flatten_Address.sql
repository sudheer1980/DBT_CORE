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
