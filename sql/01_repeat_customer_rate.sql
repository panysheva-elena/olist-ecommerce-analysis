with ABC as (
select customer_unique_id, 
COUNT(customer_unique_id) OVER() as AllCust, 
COUNT(customer_id) as qantityyorder
from olist_customers_dataset
group by customer_unique_id),
DEF as (
select AllCust, 
(select COUNT(qantityyorder) from ABC where qantityyorder >1) 
as regularClient
from ABC)
select distinct(ROUND (100.0 * regularClient/AllCust,2)) 
as Repiet_Client_Percent
from DEF;
