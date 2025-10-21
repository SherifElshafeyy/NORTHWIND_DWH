CREATE TABLE fact_orders (
    order_key              NUMBER  PRIMARY KEY,
    order_id               NUMBER,
    order_detail_id        NUMBER,

    -- Foreign keys to dimension tables
    customer_key           NUMBER,
    product_key            NUMBER,
    employee_key           NUMBER,
    shipper_key            NUMBER,
    order_date_key         NUMBER,
    shipped_date_key       NUMBER,
    paid_date_key          NUMBER,

    -- Measures
    quantity               NUMBER,
    unit_price             NUMBER,
    gross_price            NUMBER,
    discount               NUMBER,
    net_price              NUMBER,
    discount_perc          NUMBER,
    shipping_fee           NUMBER,
    taxes                  NUMBER,
    total_order_price      NUMBER,
    modified_date  date,

    -- Foreign Key Constraints
    CONSTRAINT fk_fact_customer
        FOREIGN KEY (customer_key)
        REFERENCES dim_customers(customer_key),

    CONSTRAINT fk_fact_product
        FOREIGN KEY (product_key)
        REFERENCES dim_products(product_key),

    CONSTRAINT fk_fact_employee
        FOREIGN KEY (employee_key)
        REFERENCES dim_employees(employee_key),

    CONSTRAINT fk_fact_shipper
        FOREIGN KEY (shipper_key)
        REFERENCES dim_shippers(shipper_key),

    CONSTRAINT fk_fact_order_date
        FOREIGN KEY (order_date_key)
        REFERENCES dim_date(date_key),

    CONSTRAINT fk_fact_shipped_date
        FOREIGN KEY (shipped_date_key)
        REFERENCES dim_date(date_key),

    CONSTRAINT fk_fact_paid_date
        FOREIGN KEY (paid_date_key)
        REFERENCES dim_date(date_key)
);

drop table fact_orders;
commit:

select * from fact_orders;
select * from dim_date;