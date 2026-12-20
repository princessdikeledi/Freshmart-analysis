select * 
from freshmart.freshmartdata.transactions;

SELECT *
FROM freshmart.freshmartdata.transactions
where customer_id is not null;

SELECT
    COUNT(DISTINCT transaction_id) AS total_transactions
FROM freshmart.freshmartdata.transactions
WHERE transaction_id IS NOT NULL;


SELECT
    COUNT(DISTINCT basket_value_zar) AS total_transactions
FROM freshmart.freshmartdata.transactions
WHERE basket_value_zar IS NOT NULL;

SELECT
    ROUND(SUM(basket_value_zar), 2) AS total_basket_value_zar
FROM freshmart.freshmartdata.transactions
WHERE basket_value_zar IS NOT NULL;

SELECT
    MIN(transaction_date) AS start_date,
    MAX(transaction_date) AS end_date
FROM freshmart.freshmartdata.transactions
WHERE transaction_date IS NOT NULL;

--big code--

SELECT store_id,
transaction_id,
 customer_id,
transaction_date,
day_of_week,
is_loyalty_member,
payment_method,
num_items,
    COUNT(DISTINCT transaction_id) AS total_transactions,

    ROUND(SUM(basket_value_zar), 2) AS total_basket_value_zar
FROM freshmart.freshmartdata.transactions

WHERE customer_id IS NOT NULL
    AND transaction_id IS NOT NULL
    AND basket_value_zar IS NOT NULL
    AND transaction_date IS NOT NULL

GROUP BY customer_id,
transaction_id,
store_id,
transaction_date,
day_of_week,
is_loyalty_member,payment_method,
num_items

ORDER BY total_basket_value_zar DESC;

--stores code--
select * 
from freshmart.freshmartdata.stores;

SELECT store_id,
store_name,
province,
store_format,
floor_area_sqm,
opened_year,
region_manager,
has_nearby_competitor,
    IFNULL(
        CAST(competitor_open_date AS STRING),
        'Date not provided'
    ) AS competitor_open_date

FROM freshmart.freshmartdata.stores;

--code for stockouts--

select *
from freshmart.freshmartdata.stockouts;

--combining all 3 tables--

SELECT
    t.store_id,
    t.* EXCEPT (store_id),
    s.* EXCEPT (store_id),
    st.* EXCEPT (store_id)

FROM freshmart.freshmartdata.transactions t

LEFT JOIN freshmart.freshmartdata.stores s
    ON t.store_id = s.store_id

LEFT JOIN freshmart.freshmartdata.stockouts st
    ON t.store_id = st.store_id

WHERE t.customer_id IS NOT NULL
    AND s.competitor_open_date IS NOT NULL;

  
