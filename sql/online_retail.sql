create database online_retail;
use online_retail;
    
    
select * from online_retail;
select count(*) from online_retail;
select count(*) from online_retail where customer_id is null;
select min(invoice_date),max(invoice_date) from online_retail;



-- --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Analysis


# 1. Top 10 Product by revenue and quantity

-- By Revenue

select stock_code,max(description) as Product_Name,
        sum(total_amount) as Net_Revenue
from online_retail
group by 1
order by net_revenue desc
limit 10;

-- By Quantity

select stock_code,max(description) as Product_Name,
        sum(quantity) as Net_Quantity_Sold
from online_retail
group by 1
order by net_quantity_sold desc
limit 10;


# 2. Country wise total revenue and quantity sold

select country,
         sum(total_amount) as Net_Revenue,
         sum(quantity) as Net_Quantity_Sold
from online_retail
where country is not null
group by 1
order by net_revenue desc;


# 3. Monthly Revenue Trend 

select invoice_year,invoice_month,
		 round(sum(total_amount),2)as Net_Monthly_Revenue,
         round(lag(sum(total_amount),1) over(order by invoice_year,invoice_month),2) as Prev_Month_Revenue,
         round((sum(total_amount)-lag(sum(total_amount),1) over(order by invoice_year,invoice_month))
				/lag(sum(total_amount),1) over(order by invoice_year,invoice_month)*100,2) as MoM_Growth_Pct
from online_retail
group by 1,2
order by invoice_year,invoice_month;


# 4. Return Rate(Overall,by country,by month

-- Overall

select round(sum(case when is_cancelled=0 then total_amount end),2) as Gross_Sales,
	   round(-sum(case when is_cancelled=1 then total_amount end),2) as Return_Value,
       round(100* -sum(case when is_cancelled=1 then total_amount end)
             /sum(case when is_cancelled=0 then total_amount end),2) as Return_rate,
	   count(distinct case when is_cancelled=1 then invoice_no end) as Cancelled_Invoices,
       count(distinct invoice_no) as Total_Invoices
from online_retail;

-- By country

select country,
           round(sum(case when is_cancelled=0 then total_amount end),2) as Gross_Sales,
	       round(-sum(case when is_cancelled=1 then total_amount end),2) as Return_Value,
           round(100* -sum(case when is_cancelled=1 then total_amount end)
             /sum(case when is_cancelled=0 then total_amount end),2) as Return_rate,
	   count(distinct case when is_cancelled=1 then invoice_no end) as Cancelled_Invoices,
       count(distinct invoice_no) as Total_Invoices
from online_retail
where country is not null
group by 1
having gross_sales > 10000
order by return_rate desc;

-- By month

select invoice_year,invoice_month,
       round(sum(case when is_cancelled=0 then total_amount end),2) as Gross_Sales,
	   round(-sum(case when is_cancelled=1 then total_amount end),2) as Return_Value,
       round(100* -sum(case when is_cancelled=1 then total_amount end)
             /sum(case when is_cancelled=0 then total_amount end),2) as Return_rate,
	   count(distinct case when is_cancelled=1 then invoice_no end) as Cancelled_Invoices,
       count(distinct invoice_no) as Total_Invoices
from online_retail
group by invoice_year,invoice_month
order by invoice_year,invoice_month;


# 5. Customer Segmentation ( Recency,Frequency and Monetary)

with max_date as (
    select max(invoice_date) as Latest_Order_Date
    from online_retail
),
rfm_raw as (
	select customer_id,
           datediff((select latest_order_date from max_date),max(invoice_date)) as recency_days,
           round(coalesce(sum(total_amount),0),2) as monetary,
           count(distinct invoice_no) as frequency
	from online_retail
    where customer_id is not null and is_cancelled=0
    group by customer_id
),
rfm_score as (
    select *,
           ntile(5) over(order by recency_days desc) as r_score,
           ntile(5) over(order by monetary) as m_score,
           ntile(5) over(order by frequency) as f_score
	from rfm_raw
),
rfm_segments as (
    select *,
          case when r_score>=4 and m_score>=4 and f_score>=4 then "Champion"
               when r_score>=3 and f_score>=4 then "Loyal Customer"
               when r_score>=3 and f_score<=3 then "New/Promising"
               when r_score<=2 and (f_score>=3 or m_score>=3) then "At Risk"
               else "Churned" end as customer_segments
    from rfm_score
),
segment_summary as (
    select customer_segments,
           round(coalesce(sum(monetary),0),2) as Segment_total_revenue,
           count(customer_id) as customer_count
	from rfm_segments
    group by customer_segments
)
select *,round(customer_count/sum(customer_count) over()*100,2) as customer_share_pct,
       round(segment_total_revenue/sum(segment_total_revenue) over()*100,2) as revenue_share_pct
from segment_summary
order by segment_total_revenue desc;



# AOV & Repeat Customers

-- AOV
select round(sum(total_amount)/ count(distinct case when is_cancelled = 0 then invoice_no end), 2) as AOV
from online_retail;


-- New vs Repeat Customer

with orders as (
     select customer_id,
            count(distinct invoice_no) as orders
	 from online_retail
     where customer_id is not null and is_cancelled=0
     group by customer_id
)
select case when orders=1 then 'One-time' else 'Repeat' end as Customer_Type,
       count(*) as Customers,
       round(100*count(*)/sum(count(*)) over(),2) as share_pct
from orders
group by Customer_Type;





## Creating view for power bi 

create or replace view rfm_analysis as with max_date as (
    select max(invoice_date) as Latest_Order_Date
    from online_retail
),
rfm_raw as (
	select customer_id,
           datediff((select latest_order_date from max_date),max(invoice_date)) as recency_days,
           round(coalesce(sum(total_amount),0),2) as monetary,
           count(distinct invoice_no) as frequency
	from online_retail
    where customer_id is not null and is_cancelled=0
    group by customer_id
),
rfm_score as (
    select *,
           ntile(5) over(order by recency_days desc) as r_score,
           ntile(5) over(order by monetary) as m_score,
           ntile(5) over(order by frequency) as f_score
	from rfm_raw
),
rfm_segments as (
    select *,
          case when r_score>=4 and m_score>=4 and f_score>=4 then "Champion"
               when r_score>=3 and f_score>=4 then "Loyal Customer"
               when r_score>=3 and f_score<=3 then "New/Promising"
               when r_score<=2 and (f_score>=3 or m_score>=3) then "At Risk"
               else "Churned" end as customer_segments
    from rfm_score
),
segment_summary as (
    select customer_segments,
           round(coalesce(sum(monetary),0),2) as Segment_total_revenue,
           count(customer_id) as customer_count
	from rfm_segments
    group by customer_segments
)
select *,round(customer_count/sum(customer_count) over()*100,2) as customer_share_pct,
       round(segment_total_revenue/sum(segment_total_revenue) over()*100,2) as revenue_share_pct
from segment_summary
order by segment_total_revenue desc;


create or replace view rfm_customer_detail as
with max_date as (
    select max(invoice_date) as Latest_Order_Date
    from online_retail
),
rfm_raw as (
    select customer_id,
           datediff((select Latest_Order_Date from max_date), max(invoice_date)) as recency_days,
           round(coalesce(sum(total_amount), 0), 2) as monetary,
           count(distinct invoice_no) as frequency
    from online_retail
    where customer_id is not null and is_cancelled = 0
    group by customer_id
),
rfm_score as (
    select *,
           ntile(5) over(order by recency_days desc) as r_score,
           ntile(5) over(order by monetary) as m_score,
           ntile(5) over(order by frequency) as f_score
    from rfm_raw
)
select customer_id,
       recency_days,
       frequency,
       monetary,
       r_score,
       f_score,
       m_score,
       case
           when r_score >= 4 and m_score >= 4 and f_score >= 4 then 'Champion'
           when r_score >= 3 and f_score >= 4 then 'Loyal Customer'
           when r_score >= 3 and f_score <= 3 then 'New/Promising'
           when r_score <= 2 and (f_score >= 3 or m_score >= 3) then 'At Risk'
           else 'Churned'
       end as customer_segments
from rfm_score;



create or replace view customer_type as with orders as (
     select customer_id,
            count(distinct invoice_no) as orders
	 from online_retail
     where customer_id is not null and is_cancelled=0
     group by customer_id
)
select case when orders=1 then 'One-time' else 'Repeat' end as Customer_Type,
       count(*) as Customers,
       round(100*count(*)/sum(count(*)) over(),2) as share_pct
from orders
group by Customer_Type;




