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



