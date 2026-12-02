{{ config(materialized='ephemeral') }}
select * from {{ref('BTC_Latteral_Flatten_Address')}}
where is_coinbase = false