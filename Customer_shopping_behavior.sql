select * from cleaned_customer_sales limit 30

/* revenue by gender*/

select gender, sum(purchase_amount) as revenue
from cleaned_customer_sales
group by gender

/* customer that used discount code but still did more than the avg ampunt*/

select customer_id,purchase_amount
from cleaned_customer_sales
where discount_applied='yes' and purchase_amount >= (select avg(purchase_amount) from cleaned_customer_sales)

/*top 5 product with highest review rating*/

select item_purchased, round(avg(review_rating),2) as "average rating"
from cleaned_customer_sales
group by item_purchased
order by avg(review_rating) desc
limit 5

/*compare purchase amount  between average and express shipping*/

select shipping_type,round(avg(purchase_amount),2) as "average purchase amount"
from cleaned_customer_sales
where shipping_type in('Express','Standard')
group by shipping_type

/*do subscriber spend more. compare avg spend and total revenue between subscriber and non subscrbers*/

select subscription_status,count(customer_id) as "total customer",round(avg(purchase_amount),2) as "average purchase amount",sum(purchase_amount) as "total purchase amount"
from cleaned_customer_sales
group by subscription_status

/*5 product with highest percentage of purchase with discount applied*/
select item_purchased,round(100*sum(case when discount_applied='yes' then 1 else 0 end)/count(*),2) as discount_rate
from cleaned_customer_sales
group by item_purchased
order by discount_rate desc
limit 5
/* segment customers in new returning and loyal based on thier total number of previous purchases and show the count of each segment*/

with customer_type as (
select customer_id,previous_purchases,
case 
	when previous_purchases = 1 then 'New'
    when previous_purchases between 2 and 10 then 'Returning'
	else 'Loyal'
    end as customer_segment
from cleaned_customer_sales
)
select customer_segment,count(*) as "Number of customer"
from customer_type
group by customer_segment

/* what are the top 3 most purchased product in each category*/

with item_counts as(
select category,item_purchased,count(customer_id) as total_orders,
row_number() over(partition by category order by count(customer_id) desc) as item_rank
from cleaned_customer_sales
group by category,item_purchased
)
select item_rank,category,item_purchased,total_orders
from item_counts
where item_rank<=3

/*are customers who are repeat buyers(more than 5 previous puschases) more likely to subscribe*/

select subscription_status,count(customer_id) as loyal
from cleaned_customer_sales
where previous_purchases>=5
group by subscription_status

/* what is the revenue contribution of each age group*/

select age_group,sum(purchase_amount) as total_amount
from cleaned_customer_sales
group by age_group
