{{config(severity='warn')}}

select booking_id from {{source('staging','bookings')}}
where booking_amount <200