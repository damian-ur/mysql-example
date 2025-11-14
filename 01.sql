-- Configuración básica MySQL
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ======================================================
-- DROP TABLES
-- ======================================================

DROP TABLE IF EXISTS customer_customer_demo;
DROP TABLE IF EXISTS customer_demographics;
DROP TABLE IF EXISTS employee_territories;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS shippers;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS territories;
DROP TABLE IF EXISTS us_states;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS region;
DROP TABLE IF EXISTS employees;

-- ======================================================
-- CREATE TABLES
-- ======================================================

CREATE TABLE categories (
    category_id     SMALLINT      NOT NULL,
    category_name   VARCHAR(15)   NOT NULL,
    description     TEXT,
    picture         BLOB,
    PRIMARY KEY (category_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE customer_customer_demo (
    customer_id      VARCHAR(5) NOT NULL,
    customer_type_id VARCHAR(5) NOT NULL,
    PRIMARY KEY (customer_id, customer_type_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE customer_demographics (
    customer_type_id VARCHAR(5) NOT NULL,
    customer_desc    TEXT,
    PRIMARY KEY (customer_type_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE customers (
    customer_id    VARCHAR(5)   NOT NULL,
    company_name   VARCHAR(40)  NOT NULL,
    contact_name   VARCHAR(30),
    contact_title  VARCHAR(30),
    address        VARCHAR(60),
    city           VARCHAR(15),
    region         VARCHAR(15),
    postal_code    VARCHAR(10),
    country        VARCHAR(15),
    phone          VARCHAR(24),
    fax            VARCHAR(24),
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE employees (
    employee_id        SMALLINT      NOT NULL,
    last_name          VARCHAR(20)   NOT NULL,
    first_name         VARCHAR(10)   NOT NULL,
    title              VARCHAR(30),
    title_of_courtesy  VARCHAR(25),
    birth_date         DATE,
    hire_date          DATE,
    address            VARCHAR(60),
    city               VARCHAR(15),
    region             VARCHAR(15),
    postal_code        VARCHAR(10),
    country            VARCHAR(15),
    home_phone         VARCHAR(24),
    extension          VARCHAR(4),
    photo              BLOB,
    notes              TEXT,
    reports_to         SMALLINT,
    photo_path         VARCHAR(255),
    PRIMARY KEY (employee_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE employee_territories (
    employee_id   SMALLINT    NOT NULL,
    territory_id  VARCHAR(20) NOT NULL,
    PRIMARY KEY (employee_id, territory_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE orders (
    order_id        SMALLINT     NOT NULL,
    customer_id     VARCHAR(5),
    employee_id     SMALLINT,
    order_date      DATE,
    required_date   DATE,
    shipped_date    DATE,
    ship_via        SMALLINT,
    freight         FLOAT,
    ship_name       VARCHAR(40),
    ship_address    VARCHAR(60),
    ship_city       VARCHAR(15),
    ship_region     VARCHAR(15),
    ship_postal_code VARCHAR(10),
    ship_country    VARCHAR(15),
    PRIMARY KEY (order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE products (
    product_id       SMALLINT     NOT NULL,
    product_name     VARCHAR(40)  NOT NULL,
    supplier_id      SMALLINT,
    category_id      SMALLINT,
    quantity_per_unit VARCHAR(20),
    unit_price       FLOAT,
    units_in_stock   SMALLINT,
    units_on_order   SMALLINT,
    reorder_level    SMALLINT,
    discontinued     INT          NOT NULL,
    PRIMARY KEY (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE region (
    region_id           SMALLINT    NOT NULL,
    region_description  VARCHAR(60) NOT NULL,
    PRIMARY KEY (region_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE shippers (
    shipper_id    SMALLINT    NOT NULL,
    company_name  VARCHAR(40) NOT NULL,
    phone         VARCHAR(24),
    PRIMARY KEY (shipper_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE suppliers (
    supplier_id    SMALLINT     NOT NULL,
    company_name   VARCHAR(40)  NOT NULL,
    contact_name   VARCHAR(30),
    contact_title  VARCHAR(30),
    address        VARCHAR(60),
    city           VARCHAR(15),
    region         VARCHAR(15),
    postal_code    VARCHAR(10),
    country        VARCHAR(15),
    phone          VARCHAR(24),
    fax            VARCHAR(24),
    homepage       TEXT,
    PRIMARY KEY (supplier_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE territories (
    territory_id           VARCHAR(20) NOT NULL,
    territory_description  VARCHAR(60) NOT NULL,
    region_id              SMALLINT    NOT NULL,
    PRIMARY KEY (territory_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE us_states (
    state_id      SMALLINT      NOT NULL,
    state_name    VARCHAR(100),
    state_abbr    VARCHAR(2),
    state_region  VARCHAR(50),
    PRIMARY KEY (state_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
