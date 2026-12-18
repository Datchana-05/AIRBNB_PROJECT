-- {{ config(materialized='incremental') }}  

-- select * from {{ source('staging','bookings') }}
-- {% if is_incremental() %}
-- where created_at > (
--   select coalesce(max(created_at), '1999-01-01') 
--   from {{this}}
-- )
-- {% endif %}

-- {% set inc_flag = 1%}
-- {% set inc_date = 'CREATED_AT'%}
-- {%if inc_flag==1%}
-- where {{inc_date}} >(select coalesce(max({{inc_date}}), '1999-01-01') 
-- from {{ref('bronze_bookings')}}
-- )
-- {%endif%}

