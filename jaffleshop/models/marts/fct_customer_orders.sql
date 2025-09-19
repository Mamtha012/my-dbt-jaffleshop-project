-- import CTES
with order_values_joined as 
(

select * from {{ ref("int_orders")}}

 ),

customers as 
(
select * from {{ ref("stg_jaffleshop_customers_tf")}}

),
---
customer_orders as (

select 
  order_values_joined.*,
  customers.full_name,
  customers.surname,
  customers.givenname,
-- customer level aggregations
  min(order_values_joined.order_date) over (partition by order_values_joined.customer_id)
  as customer_first_order_date,

  min(order_values_joined.valid_order_date) over (partition by order_values_joined.customer_id)
  as customer_first_non_returned_order_date,

  max(order_values_joined.valid_order_date) over (partition by order_values_joined.customer_id)
  as customer_most_recent_non_returned_order_date,

  count(*) over (partition by order_values_joined.customer_id) as customer_order_count,
  

  sum(nvl2(order_values_joined.valid_order_date,1,0)) over 
  (partition by order_values_joined.customer_id) as customer_non_returned_order_count,

  sum(
  nvl2(order_values_joined.valid_order_date,
  order_values_joined.order_value_dollars,
  0))
  over 
  (partition by order_values_joined.customer_id)
  as customer_total_lifetime_value,

 array_agg(distinct order_values_joined.order_id)
  over (partition by order_values_joined.customer_id)  
  as order_ids

from order_values_joined
inner join customers
on order_values_joined.customer_id = customers.customer_id


),
add_avg_order_values as
(
select 
*,

customer_total_lifetime_value /customer_non_returned_order_count as customer_avg_non_returned_order_value

from customer_orders
),
--final CTES
final as (  
  select 
    order_id,
    customer_id,
    surname,
    givenname,
    customer_first_order_date as first_order_date,
    customer_order_count as order_count,
    customer_total_lifetime_value as total_lifetime_value,
    customer_avg_non_returned_order_value,
    order_value_dollars,
    order_status,
    payment_status

from add_avg_order_values
)
-- Simple select statement
select * from final

