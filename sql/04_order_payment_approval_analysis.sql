with ABC as(
select order_id, order_status, order_approved_at, count(order_id) over() as total_canceled
from olist_orders_dataset 
where order_status = 'canceled'
),
ABCD as(
select total_canceled, count(order_id) over() as unpaid_canceled
from ABC
where order_approved_at = '' 
)
select distinct 
unpaid_canceled * 100.0/ total_canceled as missing_approval_rate
from ABCD;