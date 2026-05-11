6./* Generate a report which contains the top 5 customers who received an 
average high  pre_invoice_discount_pct  for the  fiscal  year 2021  and in the 
Indian  market. The final output contains these fields, 
customer_code 
customer 
average_discount_percentage */

select
dc.customer_code,
dc.customer,
round(avg(fpd.pre_invoice_discount_pct),2) as avg_discount_pct
from fact_pre_invoice_deductions fpd
join dim_customer dc on fpd.customer_code =dc.customer_code
where market = "India"
and fiscal_year =2021
group by  dc.customer_code, dc.customer
order by avg_discount_pct desc
limit 5