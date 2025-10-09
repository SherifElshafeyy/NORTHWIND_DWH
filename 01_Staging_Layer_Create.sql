-- -----------------------------------------------------
-- Table staging_customers
-- -----------------------------------------------------
CREATE TABLE staging_customers (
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
    web_page VARCHAR2(255),
    notes VARCHAR2(255),
    attachments VARCHAR2(255)
);




-- -----------------------------------------------------
-- Table staging_employees
-- -----------------------------------------------------
CREATE TABLE staging_employees (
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
    web_page VARCHAR2(255),
    notes VARCHAR2(255),
    attachments VARCHAR2(255)
);

select * from staging_employees;





-- -----------------------------------------------------
-- Table staging_privileges
-- -----------------------------------------------------
CREATE TABLE staging_privileges (
    id NUMBER(19),
    privilege_name VARCHAR2(255)
);

-- -----------------------------------------------------
-- Table staging_employee_privileges
-- -----------------------------------------------------
CREATE TABLE staging_employee_privileges (
    employee_id NUMBER(19),
    privilege_id NUMBER(19)
);




-- -----------------------------------------------------
-- Table staging_inventory_transaction_types
-- -----------------------------------------------------
CREATE TABLE staging_inv_trans_types (
    id NUMBER(19),
    type_name VARCHAR2(255)
);

select * from staging_inv_trans_types;
-- -----------------------------------------------------
-- Table staging_shippers
-- -----------------------------------------------------
CREATE TABLE staging_shippers (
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
    web_page VARCHAR2(255),
    notes VARCHAR2(255),
    attachments VARCHAR2(255)
);

select * from staging_shippers;

-- -----------------------------------------------------
-- Table staging_orders_tax_status
-- -----------------------------------------------------
CREATE TABLE staging_orders_tax_status (
    id NUMBER(19),
    tax_status_name VARCHAR2(255)
);

-- -----------------------------------------------------
-- Table staging_orders_status
-- -----------------------------------------------------
CREATE TABLE staging_orders_status (
    id NUMBER(19),
    status_name VARCHAR2(255)
);

-- -----------------------------------------------------
-- Table staging_orders
-- -----------------------------------------------------
CREATE TABLE staging_orders (
    id NUMBER(19),
    employee_id NUMBER(19),
    customer_id NUMBER(19),
    order_date NVARCHAR2(255),
    shipped_date NVARCHAR2(255),
    shipper_id NUMBER(19),
    ship_name VARCHAR2(255),
    ship_address VARCHAR2(255),
    ship_city VARCHAR2(255),
    ship_state_province VARCHAR2(255),
    ship_zip_postal_code VARCHAR2(255),
    ship_country_region VARCHAR2(255),
    shipping_fee FLOAT,
    taxes FLOAT,
    payment_type VARCHAR2(255),
    paid_date NVARCHAR2(255),
    notes VARCHAR2(255),
    tax_rate FLOAT,
    tax_status_id NUMBER(19),
    status_id NUMBER(19),
    modified_date NVARCHAR2(50)
);
DROP TABLE staging_orders;


-- -----------------------------------------------------
-- Table staging_products
-- -----------------------------------------------------
CREATE TABLE staging_products (
    supplier_ids VARCHAR2(255),
    id NUMBER(19),
    product_code VARCHAR2(255),
    product_name VARCHAR2(255),
    description VARCHAR2(255),
    standard_cost FLOAT,
    list_price FLOAT,
    reorder_level NUMBER(19),
    target_level NUMBER(19),
    quantity_per_unit VARCHAR2(255),
    discontinued NUMBER(19),
    minimum_reorder_quantity NUMBER(19),
    category VARCHAR2(255),
    attachments VARCHAR2(255)
);

-- -----------------------------------------------------
-- Table staging_purchase_order_status
-- -----------------------------------------------------
CREATE TABLE staging_purchase_order_status (
    id NUMBER(19),
    status VARCHAR2(255)
);

-- -----------------------------------------------------
-- Table staging_suppliers
-- -----------------------------------------------------
CREATE TABLE staging_suppliers (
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
    web_page VARCHAR2(255),
    notes VARCHAR2(255),
    attachments VARCHAR2(255)
);

select * from staging_suppliers;
-- -----------------------------------------------------
-- Table staging_purchase_orders
-- -----------------------------------------------------
CREATE TABLE staging_purchase_orders (
    id NUMBER(19),
    supplier_id NUMBER(19),
    created_by NUMBER(19),
    submitted_date NVARCHAR2(50),
    creation_date NVARCHAR2(50),
    status_id NUMBER(19),
    expected_date NVARCHAR2(50),
    shipping_fee FLOAT,
    taxes FLOAT,
    payment_date NVARCHAR2(50),
    payment_amount FLOAT,
    payment_method VARCHAR2(255),
    notes VARCHAR2(255),
    approved_by NUMBER(19),
    approved_date NVARCHAR2(50),
    submitted_by NUMBER(19)
);

select * from staging_purchase_orders;

-- -----------------------------------------------------
-- Table staging_inventory_transactions
-- -----------------------------------------------------
CREATE TABLE staging_inventory_transactions (
    id NUMBER(19),
    transaction_type NUMBER(19),
    transaction_created_date VARCHAR2(255),
    transaction_modified_date VARCHAR2(255),
    product_id NUMBER(19),
    quantity NUMBER(19),
    purchase_order_id NUMBER(19),
    customer_order_id NUMBER(19),
    comments VARCHAR2(255)
);

select * from staging_inventory_transactions;


-- -----------------------------------------------------
-- Table staging_invoices
-- -----------------------------------------------------
CREATE TABLE staging_invoices (
    id NUMBER(19),
    order_id NUMBER(19),
    invoice_date NVARCHAR2(255),
    due_date NVARCHAR2(255),
    tax FLOAT,
    shipping FLOAT,
    amount_due FLOAT
);



-- -----------------------------------------------------
-- Table staging_order_details_status
-- -----------------------------------------------------
CREATE TABLE staging_order_details_status (
    id NUMBER(19),
    status VARCHAR2(255)
);

-- -----------------------------------------------------
-- Table staging_order_details
-- -----------------------------------------------------
CREATE TABLE staging_order_details (
    id NUMBER(19),
    order_id NUMBER(19),
    product_id NUMBER(19),
    quantity FLOAT,
    unit_price FLOAT,
    discount FLOAT,
    status_id NUMBER(19),
    date_allocated DATE,
    purchase_order_id NUMBER(19),
    inventory_id NUMBER(19)
);

-- -----------------------------------------------------
-- Table staging_purchase_order_details
-- -----------------------------------------------------
CREATE TABLE staging_purchase_order_details (
    id NUMBER(19),
    purchase_order_id NUMBER(19),
    product_id NUMBER(19),
    quantity FLOAT,
    unit_cost FLOAT,
    date_received NVARCHAR2(255),
    posted_to_inventory NUMBER(19),
    inventory_id NUMBER(19)
);



-- -----------------------------------------------------
-- Table staging_sales_reports
-- -----------------------------------------------------
CREATE TABLE staging_sales_reports (
    group_by VARCHAR2(255),
    display VARCHAR2(255),
    title VARCHAR2(255),
    filter_row_source VARCHAR2(255),
    default_col VARCHAR2(255)
);

-- -----------------------------------------------------
-- Table staging_strings
-- -----------------------------------------------------
CREATE TABLE staging_strings (
    string_id NUMBER(19),
    string_data VARCHAR2(255)
);

commit;

CREATE TABLE staging_date (
    date_key            NUMBER(8) primary key ,
    full_date           DATE      ,
    calendar_year       NUMBER(4) ,
    calendar_quarter    NUMBER(1) ,
    calendar_month_num  NUMBER(2) ,
    calendar_month_name VARCHAR2(15)
    
);




