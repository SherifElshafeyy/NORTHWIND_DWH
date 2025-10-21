--cleaning_test staging_customer

select * from staging_customers;

--test duplicated records
select id,count(*) from (
SELECT 
    s.*,
    ROW_NUMBER() OVER (
        PARTITION BY id, company, last_name, first_name 
        ORDER BY id
    ) AS rnk
FROM staging_customers s
)
where rnk>1 group by id;

-- create view to remove duplicates and be source in m_Dim_Customers
CREATE OR REPLACE VIEW v_staging_customers AS
SELECT 
    s.id,
    s.company, s.last_name,s.first_name,s.email_address,s.job_title,s.business_phone,s.home_phone,s.mobile_phone,s.fax_number,
    s.address,s.city,s.state_province,s.zip_postal_code,s.country_region,s.notes
FROM (
    SELECT 
        s.*,
        ROW_NUMBER() OVER (
            PARTITION BY id, company, last_name, first_name 
            ORDER BY id
        ) AS rnk
    FROM staging_customers s
) s
WHERE s.rnk = 1;

select * from v_staging_customers;

-- check trim for last_name , first_name
SELECT 
    id, 
    COUNT(*) AS cnt
FROM v_staging_customers
WHERE first_name <> TRIM(first_name)
GROUP BY id;

-- dim_employees
SELECT *
FROM staging_employees e
LEFT JOIN staging_employee_privileges ep 
    ON e.id = ep.employee_id
LEFT JOIN staging_privileges p 
    ON p.id = ep.privilege_id;
    
    SELECT * FROM staging_employees;
    
-- test staging_products

select * from staging_products;

SELECT 
    count(*)
FROM (
    SELECT 
        s.*,
        ROW_NUMBER() OVER (
            PARTITION BY id, id, product_code, product_name 
            ORDER BY id
        ) AS rnk
    FROM staging_products s
) s
WHERE s.rnk > 1;





SELECT 
    o.id AS order_id,
    od.id AS order_detail_id,
    o.employee_id,
    od.product_id,
    o.customer_id,
    o.shipper_id,
    o.order_date,
    TO_DATE(o.shipped_date, 'DD-MM-RR HH24:MI'),

    o.shipped_date,
    o.paid_date,
    MODIFIED_DATE,

    -- Handle NULLs and zeros in numeric columns
    NULLIF(od.quantity, 0) AS quantity,
    NULLIF(od.unit_price, 0) AS unit_price,

    -- Correct sales amount calculation
    CASE 
        WHEN od.quantity IS NULL OR od.unit_price IS NULL OR od.quantity = 0 OR od.unit_price = 0 
            THEN NULL
        ELSE od.quantity * od.unit_price
    END AS sales_amount,

    od.discount,

    -- Net sales amount (subtract discount)
    CASE 
        WHEN od.quantity IS NULL OR od.unit_price IS NULL OR od.quantity = 0 OR od.unit_price = 0 
            THEN NULL
        ELSE (od.quantity * od.unit_price) - od.discount
    END AS net_sales_amount,

    -- Discount percentage with divide-by-zero protection
    (od.discount / NULLIF((od.quantity * od.unit_price), 0)) AS discount_perc,

    o.shipping_fee,
    o.taxes,

    -- Total order amount
    CASE 
        WHEN od.quantity IS NULL OR od.unit_price IS NULL OR od.quantity = 0 OR od.unit_price = 0 
            THEN NULL
        ELSE ((od.quantity * od.unit_price) - od.discount + o.shipping_fee + o.taxes)
    END AS total_order_amount

FROM 
    staging_orders o
LEFT JOIN 
    staging_order_details od
    ON o.id = od.order_id;




SELECT * FROM DIM_DATE ;





SELECT 
    po.id AS purchase_order_id,
    pod.id AS purchase_order_detail_id,
    po.supplier_id,
    po.created_by,
    po.approved_by,
    pod.product_id,

    
    po.creation_date,
    po.approved_date,
    pod.date_received,

    -- measures
    pod.quantity,
    pod.unit_cost,
    po.shipping_fee,
    po.taxes,
   

    CASE 
        WHEN pod.quantity IS NULL OR pod.unit_cost IS NULL OR pod.quantity = 0 OR pod.unit_cost = 0 
            THEN NULL
        ELSE pod.quantity * pod.unit_cost
    END AS gross_amount,

    CASE 
        WHEN pod.quantity IS NULL OR pod.unit_cost IS NULL OR pod.quantity = 0 OR pod.unit_cost = 0 
            THEN NULL
        ELSE (pod.quantity * pod.unit_cost) + po.shipping_fee + po.taxes
    END AS total_purchase_cost

FROM 
    STAGING_PURCHASE_ORDERS po
INNER JOIN 
    STAGING_PURCHASE_ORDER_DETAILS pod
    ON po.id = pod.purchase_order_id;


select*
from STAGING_PURCHASE_orders po inner join STAGING_PURCHASE_ORDER_DETAILS pod
on po.id = pod.purchase_order_id;

















