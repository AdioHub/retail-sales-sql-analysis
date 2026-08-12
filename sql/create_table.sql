-- Retail Sales SQL Analysis
-- PostgreSQL schema

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales (
    order_id        VARCHAR(20) PRIMARY KEY,
    order_date      DATE NOT NULL,
    customer_id     VARCHAR(20) NOT NULL,
    region          VARCHAR(20) NOT NULL,
    category        VARCHAR(50) NOT NULL,
    product         VARCHAR(100) NOT NULL,
    quantity        INTEGER NOT NULL CHECK (quantity > 0),
    unit_price      NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    discount_pct    NUMERIC(5,2) NOT NULL DEFAULT 0,
    sales           NUMERIC(12,2) NOT NULL,
    cost            NUMERIC(12,2) NOT NULL,
    profit          NUMERIC(12,2) NOT NULL
);

-- Import data using pgAdmin's Import/Export tool
-- or psql:
-- \copy retail_sales FROM 'data/retail_sales.csv' DELIMITER ',' CSV HEADER;
