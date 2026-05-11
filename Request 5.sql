5./*Get the products that have the highest and lowest manufacturing costs. 
The final output should contain these fields, 
product_code 
product 
manufacturing_cost*/

SELECT 
dp.product_code,
dp.product,
fmc.manufacturing_cost
from fact_manufacturing_cost fmc
join dim_product dp 
ON fmc.product_code=dp.product_code
where fmc.manufacturing_cost=
( select max(manufacturing_cost) from
fact_manufacturing_cost )
or
fmc.manufacturing_cost = (select min(manufacturing_cost)
from fact_manufacturing_cost)