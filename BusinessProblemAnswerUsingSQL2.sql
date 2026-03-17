--what are the top 3  most purchased produscts within the each category ?

with item_counts as (
select category, item_purchased, count(customer_id) as total_orders,
ROW_NUMBER() over(partition by category
order by count(customer_id) DESC) as item_rank
FROM customer
Group by category, item_purchased
)
select item_rank, category, item_purchased, total_orders
FROM item_counts
Where item_rank<=3


--Are customer who are repeat buyers (more than 5 previous purchases ) also likely to subscribe?

select subscription_status,
count(customer_id)as repeat_buyers
FROM customer
where previous_purchases >5 
group by subscription_status 

--what is the revenue contribution of each age group ?
select age_group,
SUM(purchase_amount) as total_revenue
FROM customer
Group BY age_group
ORDER BY total_revenue DESC;


                                                                             