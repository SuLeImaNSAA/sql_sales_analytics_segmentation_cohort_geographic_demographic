CREATE OR REPLACE VIEW public.cleaned_sales_view AS 
SELECT 
    s.orderkey,
    s.linenumber,
    s.orderdate AS order_date,
    s.deliverydate AS delivery_date,
    s.customerkey,
    c.givenname AS customer_first_name,
    c.surname AS customer_last_name,
    c.gender,
    c.age,
    c.occupation,
    c.city,
    c.statefull AS state,
    c.countryfull AS country,
    c.latitude,
    c.longitude,
    s.quantity,
    s.unitprice,
    s.netprice,
    s.unitcost,
    s.currencycode AS currency,
    -- CORRECTED: Added parentheses to ensure proper calculation
    (s.netprice - (s.unitcost * s.quantity::double precision)) AS profit,
    ROUND((((s.netprice - (s.unitcost * s.quantity::double precision)) / NULLIF(s.netprice, 0)))::numeric * 100, 2) AS gross_margin,
    s.deliverydate - s.orderdate AS delivery_delay_days
FROM sales s
JOIN customer c ON s.customerkey = c.customerkey
WHERE s.orderkey IS NOT NULL 
    AND s.orderdate IS NOT NULL 
    AND s.customerkey IS NOT NULL 
    AND s.productkey IS NOT NULL 
    AND s.quantity > 0 
    AND s.unitprice > 0::double precision
    AND s.unitcost > 0::double precision
    AND s.netprice > 0::double precision
    AND s.deliverydate >= s.orderdate;