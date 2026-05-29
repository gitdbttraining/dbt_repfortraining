with source_data as (

    select * from {{ ref(dbt_schema_staging_learn.'Address_test') }}

)

select
    address_id,
    street,
    city,
    state,
    postal_code,
    country
from source_data
where country = 'USA' -- Your filter condition here
