 with ABC as(select olist_customers_dataset.customer_unique_id, 
 olist_orders_dataset.order_id, 
 olist_orders_dataset.order_purchase_timestamp,
 olist_orders_dataset.order_status,
 row_number() OVER (
    PARTITION BY olist_customers_dataset.customer_unique_id
    ORDER BY olist_orders_dataset.order_purchase_timestamp ASC
) as row_numb
from olist_customers_dataset
join olist_orders_dataset
on olist_customers_dataset.customer_id = olist_orders_dataset.customer_id
ORDER BY row_numb desc,olist_customers_dataset.customer_unique_id),
ABCD as(select customer_unique_id, 
 order_id, 
 order_purchase_timestamp,
 order_status,
 row_numb
 from ABC
 where order_status = 'canceled'),
 ABCDE as(select 
 (select count(order_id) from ABC) as all_orders,
(select count (row_numb) from ABC where row_numb = 1) as all_initial_orders,
(select count (row_numb) from ABC where row_numb > 1) as all_repiet_orders,
(select count(order_id) from ABC where order_status = 'canceled') as all_canceled_orders,
(select count(row_numb) from ABCD where row_numb =1) as initial_canceled_orders,
(select count(row_numb) from ABCD where row_numb >1) as repiet_canceled_orders)
select all_initial_orders, all_repiet_orders, all_canceled_orders, initial_canceled_orders, repiet_canceled_orders,
ROUND(initial_canceled_orders * 100.0 / all_initial_orders,2) as initial_cancel_rate,
round(repiet_canceled_orders * 100.0/ all_repiet_orders,2) as repiet_cancel_rate
from ABCDE;
