CREATE TABLE fact_purchase_orders (
    purchase_order_key           NUMBER(19) primary key,
    purchase_order_id            NUMBER(19),          
    purchase_order_detail_id     NUMBER(19),
    
    supplier_key                 NUMBER(19),                      -- FK to dim_supplier
    product_key                  NUMBER(19),                      -- FK to dim_product
    employee_created_key         NUMBER(19),                      -- FK to dim_employee (created_by)
    employee_approved_key        NUMBER(19),                      -- FK to dim_employee (approved_by)

    creation_date_key            NUMBER(19),                      -- FK to dim_date
    approved_date_key            NUMBER(19),                      -- FK to dim_date
    received_date_key            NUMBER(19),                      -- FK to dim_date

    quantity                     NUMBER(10,2),
    unit_cost                    NUMBER(10,2),
    shipping_fee                 NUMBER(10,2),
    taxes                        NUMBER(10,2),

    gross_price                 NUMBER(15,2),                    -- quantity * unit_cost
    total_purchase_price          NUMBER(15,2)                   -- (quantity * unit_cost) + shipping + taxes


);

-- Supplier
ALTER TABLE fact_purchase_orders ADD CONSTRAINT fk_fact_po_supplier
    FOREIGN KEY (supplier_key)
    REFERENCES dim_suppliers(supplier_key);

-- Product
ALTER TABLE fact_purchase_orders ADD CONSTRAINT fk_fact_po_product
    FOREIGN KEY (product_key)
    REFERENCES dim_products(product_key);

-- Employee who created the PO
ALTER TABLE fact_purchase_orders ADD CONSTRAINT fk_fact_po_created
    FOREIGN KEY (employee_created_key)
    REFERENCES dim_employees(employee_key);

-- Employee who approved the PO
ALTER TABLE fact_purchase_orders ADD CONSTRAINT fk_fact_po_approved
    FOREIGN KEY (employee_approved_key)
    REFERENCES dim_employees(employee_key);

-- Creation date
ALTER TABLE fact_purchase_orders ADD CONSTRAINT fk_fact_po_creation_date
    FOREIGN KEY (creation_date_key)
    REFERENCES dim_date(date_key);

-- Approved date
ALTER TABLE fact_purchase_orders ADD CONSTRAINT fk_fact_po_approved_date
    FOREIGN KEY (approved_date_key)
    REFERENCES dim_date(date_key);

-- Received date
ALTER TABLE fact_purchase_orders ADD CONSTRAINT fk_fact_po_received_date
    FOREIGN KEY (received_date_key)
    REFERENCES dim_date(date_key);
    
select * from fact_purchase_orders;
drop table fact_purchase_orders;
