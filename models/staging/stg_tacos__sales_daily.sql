-- One row per store, day and part of the day, with duplicate rows removed.

with source as (

    select * from {{ source('tacos_raw', 'SALES_DAILY') }}

),

deduplicated as (

    select distinct * from source

)

select
    transaction_date || '|' || store_id || '|' || day_part as sales_daily_id,
    transaction_date                                       as sales_date,
    store_id,
    day_part,
    net_sales,
    ticket_count                                           as tickets
from deduplicated
