-- ======================================================
-- FOREIGN KEYS
-- ======================================================

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    ADD CONSTRAINT fk_orders_employees
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id),
    ADD CONSTRAINT fk_orders_shippers
        FOREIGN KEY (ship_via)
        REFERENCES shippers (shipper_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_categories
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id),
    ADD CONSTRAINT fk_products_suppliers
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers (supplier_id);

ALTER TABLE territories
    ADD CONSTRAINT fk_territories_region
        FOREIGN KEY (region_id)
        REFERENCES region (region_id);

ALTER TABLE employee_territories
    ADD CONSTRAINT fk_employee_territories_employees
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id),
    ADD CONSTRAINT fk_employee_territories_territories
        FOREIGN KEY (territory_id)
        REFERENCES territories (territory_id);

ALTER TABLE customer_customer_demo
    ADD CONSTRAINT fk_customer_customer_demo_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    ADD CONSTRAINT fk_customer_customer_demo_customer_demographics
        FOREIGN KEY (customer_type_id)
        REFERENCES customer_demographics (customer_type_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_employees
        FOREIGN KEY (reports_to)
        REFERENCES employees (employee_id);

SET FOREIGN_KEY_CHECKS = 1;
