4./* Follow-up: Which segment had the most increase in unique products in 
2021 vs 2020? The final output contains these fields, 
segment 
product_count_2020 
product_count_2021 
difference*/

WITH product_count AS (
    SELECT 
        YEAR(date) AS year,
        COUNT(DISTINCT product_code) AS unique_products
    FROM gdb023.fact_sales_monthly
    WHERE YEAR(date) IN (2020, 2021)
    GROUP BY YEAR(date)
)

SELECT 
    MAX(CASE WHEN year = 2020 THEN unique_products END) AS unique_products_2020,
    MAX(CASE WHEN year = 2021 THEN unique_products END) AS unique_products_2021,
    
    ROUND(
        (
            MAX(CASE WHEN year = 2021 THEN unique_products END) -
            MAX(CASE WHEN year = 2020 THEN unique_products END)
        )
        /
        MAX(CASE WHEN year = 2020 THEN unique_products END) * 100
    , 2) AS percentage_chg

FROM product_count ;

with segment_products as ( select
dp.segment,
year(fsm.date ) as year,
count(distinct fsm. product_code) as product_count
from fact_sales_monthly fsm
join dim_product dp
on fsm.product_code = dp.product_code
where year(fsm.date) in (2020, 2021)
group by dp.segment,
year(fsm. date)
)
select
segment,
MAX(CASE WHEN year = 2020 THEN Product_count END) AS Product_count_2020,
    MAX(CASE WHEN year = 2021 THEN Product_count END) AS Product_count_2021,
    
MAX(CASE WHEN year = 2021 THEN Product_count END) -
            MAX(CASE WHEN year = 2020 THEN Product_count END) as difference
            from segment_products
            group by segment
            order by difference desc
            