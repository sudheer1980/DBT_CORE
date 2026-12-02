{{config(materialized = 'view')}}

select address,
sum(value) as total_sent,
count(*) Transaction_count 
from {{ref('Stg_BTC_Ephmeral_Materialization')}}
where value > 10
group by address
order by total_sent desc



--  belwo view created in debug mode, which was ran inSF db
-- create or replace   view BTC.BTC_SCHEMA.Stg_Use_Ephemeral_in_this
  
  
  
  
--   as (
    
-- with __dbt__cte__Stg_BTC_Ephmeral_Materialization as (

-- select * from BTC.BTC_SCHEMA.BTC_Latteral_Flatten_Address
-- where is_coinbase = false
-- ) select address,
-- sum(value) as total_sent,
-- count(*) Transaction_count 
-- from __dbt__cte__Stg_BTC_Ephmeral_Materialization
-- where value > 10
-- group by address
-- order by total_sent desc
--   ) 