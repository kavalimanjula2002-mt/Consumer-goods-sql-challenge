9./*  Which channel helped to bring more gross sales in the fiscal year 2021 
and the percentage of contribution?  The final output  contains these fields, 
channel 
gross_sales_mln 
percentage */

SELECT 
 dc.channel , 
round(sum(fsm.sold_quantity*fgp.gross_price)/1000000 ,2) as gross_sales_mln,
round(
(
sum(fsm.sold_quantity*fgp.gross_price)/ (
 select sum(fsm2.sold_quantity * fgp2.gross_price)
from fact_sales_monthly fsm2
join fact_gross_price fgp2 on fsm2.product_code=fgp2.product_code where fsm2.fiscal_year =2021
 )
 ) * 100
 ,2) as percentage
from fact_sales_monthly fsm
join dim_customer dc on dc.customer_code= fsm.customer_code
join fact_gross_price fgp on fgp.product_code= fsm.product_code
where fsm.fiscal_year =2021
group by  dc.channel
order by gross_sales_mln desc