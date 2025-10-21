-- Dim_Customers Creation

CREATE TABLE Dim_customers (
    Customer_key NUMBER(6) PRIMARY KEY ,
    Customer_id NUMBER(19),
    company VARCHAR2(255),
    last_name VARCHAR2(255),
    first_name VARCHAR2(255),
    email_address VARCHAR2(255),
    job_title VARCHAR2(255),
    business_phone VARCHAR2(255),
    home_phone VARCHAR2(255),
    mobile_phone VARCHAR2(255),
    fax_number VARCHAR2(255),
    address VARCHAR2(255),
    city VARCHAR2(255),
    state_province VARCHAR2(255),
    zip_postal_code VARCHAR2(255),
    country_region VARCHAR2(255),
    notes VARCHAR2(255),
    effective_date DATE ,
    end_date DATE,
    status NVARCHAR2(5)
);

select * from dim_customers
order by customer_id;

drop table dim_customers;


--Dim_Employees Creation

CREATE TABLE Dim_employees (
    employee_key Number(19) Primary key,
    employee_id NUMBER(19),
    company VARCHAR2(255),
    last_name VARCHAR2(255),
    first_name VARCHAR2(255),
    email_address VARCHAR2(255),
    job_title VARCHAR2(255),
    business_phone VARCHAR2(255),
    home_phone VARCHAR2(255),
    mobile_phone VARCHAR2(255),
    fax_number VARCHAR2(255),
    address VARCHAR2(255),
    city VARCHAR2(255),
    state_province VARCHAR2(255),
    zip_postal_code VARCHAR2(255),
    country_region VARCHAR2(255),
    employee_privilege VARCHAR2(100),
    notes VARCHAR2(255),
    effective_date DATE
);

select * from dim_employees;

drop table dim_employees;

-- Dim_Shippers Creation
CREATE TABLE Dim_shippers (
    shipper_key NUMBER(19) PRIMARY KEY,
    id NUMBER(19),
    company VARCHAR2(255),
    last_name VARCHAR2(255),
    first_name VARCHAR2(255),
    email_address VARCHAR2(255),
    job_title VARCHAR2(255),
    business_phone VARCHAR2(255),
    home_phone VARCHAR2(255),
    mobile_phone VARCHAR2(255),
    fax_number VARCHAR2(255),
    address VARCHAR2(255),
    city VARCHAR2(255),
    state_province VARCHAR2(255),
    zip_postal_code VARCHAR2(255),
    country_region VARCHAR2(255),
    notes VARCHAR2(255),
    effective_date DATE 
    
);

select * from dim_shippers;
drop table dim_shippers;

--Dim_suppliers Creation
CREATE TABLE Dim_suppliers (
    supplier_key number(19) primary key,
    id NUMBER(19),
    company VARCHAR2(255),
    last_name VARCHAR2(255),
    first_name VARCHAR2(255),
    email_address VARCHAR2(255),
    job_title VARCHAR2(255),
    business_phone VARCHAR2(255),
    home_phone VARCHAR2(255),
    mobile_phone VARCHAR2(255),
    fax_number VARCHAR2(255),
    address VARCHAR2(255),
    city VARCHAR2(255),
    state_province VARCHAR2(255),
    zip_postal_code VARCHAR2(255),
    country_region VARCHAR2(255),
    notes VARCHAR2(255),
    effective_date DATE 
    
);

select * from dim_suppliers;

drop table dim_suppliers;


CREATE TABLE Dim_products (
    product_key NUMBER(19) PRIMARY KEY,
    PRODUCT_id NUMBER(19),
    product_code VARCHAR2(255),
    product_name VARCHAR2(255),
    description VARCHAR2(255),
    category VARCHAR2(255),
    standard_cost FLOAT,
    list_price FLOAT,
    reorder_level NUMBER(19),
    target_level NUMBER(19),
    quantity_per_unit VARCHAR2(255),
    discontinued NUMBER(19),
    minimum_reorder_quantity NUMBER(19),
    supplier_ids NUMBER(19),
    effective_date DATE ,
    end_date DATE,
    status varchar2 (10)
);

drop table dim_products;

select * from dim_products ORDER BY PRODUCT_ID;

-- Dim_Date creation
CREATE TABLE Dim_date (
    date_key            NUMBER(8) primary key ,
    full_date           DATE      ,
    calendar_year       NUMBER(4) ,
    calendar_quarter    NUMBER(1) ,
    calendar_month_num  NUMBER(2) ,
    calendar_month_name VARCHAR2(15)
    
);


select * from dim_date;
