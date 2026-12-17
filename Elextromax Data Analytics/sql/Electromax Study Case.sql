-- SQL for questions --
-- Question: What are the top 5 highest-value transactions in December 2025 (YYYYMMDD) with status Completed?!
select sales_id, product_id, quantity, net_total, payment_method, transaction_status
from fact_sales
where transaction_status = 'Completed' and time_id between 20251201 and 20251231 -- between
order by net_total desc -- highest
limit 5;

-- Answer:
-- Top Transaction #1: sales_id 54608 for product_id 3 with 3 units totaling IDR 47,997,000 using Bank Transfer.
-- Top Transactions #2 & #3: sales_id 54441 (0% Installment) and 55673 (Bank Transfer), each for product_id 16 with 3 units at the same value of IDR 37,497,000.
-- Top Transaction #4: sales_id 56125 for product_id 6 with 3 units totaling IDR 34,497,000 using Credit Card.
-- Top Transaction #5: sales_id 54630 for product_id 3 with 2 units totaling IDR 31,998,000 using QRIS.


-- join/inner join: connecting one table to the main table via a column
-- displaying product name
select sales_id, fs.product_id, quantity, net_total, payment_method, product_name
from fact_sales fs -- left table, aliased as fs
join dim_products dp -- right table
on fs.product_id = dp.product_id -- joining process
where transaction_status = 'Completed' and time_id between 20251201 and 20251231 -- between
order by net_total desc -- highest
limit 5;
-- insight:
-- *All 5 highest transactions at year-end came from purchases of
-- *high-priced home electronics products
-- *(large-screen TVs and Side-by-Side Refrigerators) in quantities of more than
-- *one unit per transaction (2-3 units)

-- *LG 55" OLED 4K TV became the product contributing the most
-- *high-value transactions on this list (appearing twice with a
-- *combined value of nearly IDR 80 million from just two transactions).


-- left join
-- Which products have zero sales at all?
select dp.product_id, product_name, sales_id
from dim_products dp
left join fact_sales fs
on dp.product_id = fs.product_id
where fs.sales_id is null;
-- insight:
-- there are no unsold products; all products have sales
-- meaning sales performance is strong

-- multiple joins
-- Which products were the top-selling in December 2025,
-- and from which store or city were those products sold?
select sales_id, fs.product_id, quantity, net_total, payment_method, product_name, ds.store_name, ds.city
from fact_sales fs -- left table, aliased as fs
join dim_products dp -- right table
on fs.product_id = dp.product_id -- joining process
join dim_stores ds
on fs.store_id = ds.store_id
where transaction_status = 'Completed' and time_id between 20251201 and 20251231 -- between
order by net_total desc -- highest
limit 5;

-- insight:
-- Jakarta Flagship Dominance: Out of the top 5 year-end transactions,
-- 3 transactions occurred in the Jakarta area—including the highest transaction value of IDR 47,997,000
-- at ElektroMax Pondok Indah Mall (South Jakarta)
-- for the purchase of 3 units of LG 55 OLED 4K TV,
-- as well as two high-value transactions at ElektroMax Grand Indonesia (Central Jakarta)
-- with a combined total reaching IDR 71,994,000.


-- Strong Potential Outside Greater Jakarta: ElektroMax Paragon Mall
-- (Semarang) and ElektroMax Paris Van Java (Bandung) branches successfully entered
-- the top 5 highest transactions with values of
-- IDR 37,497,000 and IDR 31,998,000 respectively,
-- showing that purchasing power for premium electronics at year-end is not concentrated only in Jakarta.

-- group by + aggregation
-- question: what is the total sales per store? (want it more concise)
select ds.store_name, sum(fs.net_total) total_sales
from fact_sales fs
join dim_stores ds
on fs.store_id = ds.store_id
where fs.transaction_status = 'Completed'
group by ds.store_name
order by total_sales desc;

-- having
-- Which stores have total transactions above 24 billion?
select ds.store_name, sum(fs.net_total) as total_sales
from fact_sales fs
join dim_stores ds
on fs.store_id = ds.store_id
where fs.transaction_status = 'Completed' -- non-mathematical comparison, filters raw rows
group by ds.store_name
having sum(fs.net_total) > 24000000000 -- filters aggregated results, using math
order by total_sales desc;

-- study case
-- Show the top 5 brands with the highest average transaction value, specifically from members (excluding walk-in customers), and only brands with at least 1,000 transactions
select dp.brand, avg(fs.net_total) as avg_transaction, count(*) as total_transactions -- count(*) counts rows as transaction count since rows are guaranteed unique
from fact_sales fs
join dim_products dp
on fs.product_id = dp.product_id
where fs.transaction_status = 'Completed' and fs.customer_id != 1
group by dp.brand
having count(*) >= 1000
order by avg_transaction desc
limit 5;

-- subquery in where
-- Which products are priced above the average price of all products?
select product_name, brand, regular_price
from dim_products
where regular_price > (
	select avg(regular_price) from dim_products
	)
order by regular_price desc;

-- subquery in from
-- What is the average total sales across stores? --> returns 1 value --> sum total sales --> avg total
select avg(store_total_sales) as avg_store_sales
from (select ds.store_name, sum(net_total) as store_total_sales
	from fact_sales fs
	join dim_stores ds
	on fs.store_id = ds.store_id
	group by ds.store_name)
as store_summary;

-- Which stores have sales above the average store sales?

select store_name, total_sales
from (
	select ds.store_name, sum(fs.net_total) as total_sales
	from fact_sales fs
	join dim_stores ds
	on fs.store_id = ds.store_id
	where fs.transaction_status = 'Completed'
	group by ds.store_name
) as store_summary
where total_sales > (
	select avg(total_sales) as avg_store_sales
from(
	select ds.store_name, sum(fs.net_total) as total_sales
	from fact_sales fs
	join dim_stores ds
	on fs.store_id = ds.store_id
	where fs.transaction_status = 'Completed'
	group by ds.store_name
) as store_summary2
)
order by total_sales desc;

-- CTE (common table expression)
-- to simplify subqueries
with total_per_store as (
select ds.store_name, sum(fs.net_total) as total_sales
	from fact_sales fs
	join dim_stores ds
	on fs.store_id = ds.store_id
	where fs.transaction_status = 'Completed'
	group by ds.store_name
)
select store_name, total_sales
from total_per_store
where total_sales > (select avg(total_sales) from total_per_store)
order by total_sales desc;

-- By what percentage did those stores exceed the average sales? so those stores can be rewarded
with total_per_store as (
select ds.store_name, sum(fs.net_total) as total_sales
	from fact_sales fs
	join dim_stores ds
	on fs.store_id = ds.store_id
	where fs.transaction_status = 'Completed'
	group by ds.store_name
),
company_average as (select avg(total_sales) as avg_total from total_per_store)

select
	tps.store_name,
	tps.total_sales,
	ca.avg_total,
	round(((tps.total_sales - ca.avg_total) / ca.avg_total) * 100, 2) pct_above_average
from total_per_store tps, company_average ca
where tps.total_sales > ca.avg_total
order by tps.total_sales desc;
-- top five stores above average
-- the gap is not far from the average
-- whether 2% is large or not depends on business context and company scale
