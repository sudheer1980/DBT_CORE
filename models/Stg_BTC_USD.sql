{{config(materialized = 'view')}}
with CTE as(
select address,
sum(value) as total_sent,
count(*) Transaction_count 
from {{ref('Stg_BTC_Ephmeral_Materialization')}}
where value > 10
group by address
order by total_sent desc
),
LATEST_PRICE as (
    select market_cap_usd
    from {{ref('btc_usd')}}
    where to_date(replace(event_date,'UTC','')) = current_date()
)

select 
c.address,
c.total_sent,
c.Transaction_count,
(p.market_cap_usd * c.total_sent) as Total_sent_Usd
from CTE c
cross join LATEST_PRICE p 
order by c.total_sent desc