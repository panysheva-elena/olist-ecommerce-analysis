SELECT count(order_id) as number_orders, count(distinct(olist_customers_dataset.customer_unique_id)) as number_customers, 
order_status, COUNT(order_status) as statuses
from olist_customers_dataset
join olist_orders_dataset
on olist_customers_dataset.customer_id = olist_orders_dataset.customer_id
group by order_status
order by statuses desc;