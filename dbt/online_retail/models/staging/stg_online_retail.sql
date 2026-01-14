{{ config(materialized='view') }}
-- Staging model: stg_online_retail
-- Purpose: Clean and type raw online retail CSV data
-- Scope: Renaming, casting, trimming, simple derived columns only
-- Notes:
--   - invoicedate is parsed using try_to_timestamp
--   - unparseable dates will result in NULL
--   - no rows are filtered or aggregated

with source as (

    select *
    from {{ source('raw', 'online_retail') }}

),

renamed as (

    select
        invoiceno::varchar as invoice_no,
        stockcode::varchar as stock_code,
        trim(description) as product_description,
        quantity::integer as quantity,
        unitprice::numeric(10,2) as unit_price,
        try_to_timestamp(invoicedate, 'MM/DD/YYYY HH24:MI') as invoice_timestamp,
        customerid::integer as customer_id,
        country::varchar as country
    from source

),

final as (

    select
        *,
        quantity * unit_price as line_revenue
    from renamed

)

select *
from final