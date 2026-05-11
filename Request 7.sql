7./* Get the complete report of the Gross sales amount for the customer  “Atliq 
Exclusive”  for each month  .  This analysis helps to  get an idea of low and 
high-performing months and take strategic decisions. 
The final report contains these columns: 
Month 
Year 
Gross sales Amount*/

select
year(fsm.date) as year,
monthname(fsm.date) as month,
round(sum(fsm.sold_quantity*fgp.gross_price),2) as Gross_sales_amount
from fact_sales_monthly fsm
join dim_customer dc on 
dc.customer_code= fsm.customer_code
join fact_gross_price fgp on 
fgp.product_code = fsm.product_code
where dc. customer= "Atliq Exclusive"
group by year, month
