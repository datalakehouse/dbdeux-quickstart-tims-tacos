-- Business-ready table: one row per store per day.
-- We keep no averages here. An average of daily averages gives a wrong answer.

with sales as (

    select * from {{ ref('stg_tacos__sales_daily') }}

),

stores as (

    select
        store_id,
        trim(store_name) as store_name,
        region
    from {{ source('tacos_raw', 'LOCATIONS') }}

)

select
    sales.store_id || '|' || sales.sales_date  as store_day_id,
    sales.sales_date,
    sales.store_id,
    coalesce(stores.store_name, 'Unknown')     as store_name,
    coalesce(stores.region, 'Unknown')         as region,
    sum(sales.net_sales)                       as net_sales,
    sum(sales.tickets)                         as tickets
from sales
left join stores
    on sales.store_id = stores.store_id
group by 1, 2, 3, 4, 5
