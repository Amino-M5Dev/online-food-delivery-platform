-- 01_schema.sql : Online Food Delivery Platform (PostgreSQL / Supabase)
-- Safe to re-run: drops old tables first (child tables before parents).
DROP TABLE IF EXISTS deliveries, payments, order_items, orders,
                     menu_items, restaurants, customers CASCADE;

CREATE TABLE customers (
    customer_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    phone         VARCHAR(20),
    city          VARCHAR(50)  NOT NULL,
    address       VARCHAR(200),
    registered_at TIMESTAMP    NOT NULL DEFAULT now()
);

CREATE TABLE restaurants (
    restaurant_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    cuisine_type  VARCHAR(50)  NOT NULL,
    city          VARCHAR(50)  NOT NULL,
    rating        NUMERIC(2,1) DEFAULT 0 CHECK (rating BETWEEN 0 AND 5),
    is_active     BOOLEAN      NOT NULL DEFAULT true,
    opened_date   DATE         NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE menu_items (
    item_id       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    restaurant_id INT           NOT NULL REFERENCES restaurants(restaurant_id),
    item_name     VARCHAR(100)  NOT NULL,
    category      VARCHAR(50)   NOT NULL,
    price         NUMERIC(8,2)  NOT NULL CHECK (price > 0),
    is_available  BOOLEAN       NOT NULL DEFAULT true,
    CONSTRAINT uq_menu_item UNIQUE (restaurant_id, item_name)
);

CREATE TABLE orders (
    order_id         INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id      INT          NOT NULL REFERENCES customers(customer_id),
    restaurant_id    INT          NOT NULL REFERENCES restaurants(restaurant_id),
    order_date       TIMESTAMP    NOT NULL DEFAULT now(),
    status           VARCHAR(20)  NOT NULL DEFAULT 'Pending'
                     CHECK (status IN ('Pending','Preparing','Delivered','Cancelled')),
    delivery_address VARCHAR(200) NOT NULL
);

CREATE TABLE order_items (
    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id      INT          NOT NULL REFERENCES orders(order_id),
    item_id       INT          NOT NULL REFERENCES menu_items(item_id),
    quantity      INT          NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price    NUMERIC(8,2) NOT NULL CHECK (unit_price >= 0),  -- price at order time
    CONSTRAINT uq_order_item UNIQUE (order_id, item_id)
);

CREATE TABLE payments (
    payment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id   INT           NOT NULL UNIQUE REFERENCES orders(order_id),
    method     VARCHAR(20)   NOT NULL
               CHECK (method IN ('Card','Cash','Online Wallet')),
    status     VARCHAR(20)   NOT NULL DEFAULT 'Pending'
               CHECK (status IN ('Paid','Pending','Failed','Refunded')),
    amount     NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    paid_at    TIMESTAMP
);

CREATE TABLE deliveries (
    delivery_id       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id          INT          NOT NULL UNIQUE REFERENCES orders(order_id),
    driver_name       VARCHAR(100) NOT NULL,
    status            VARCHAR(20)  NOT NULL DEFAULT 'Assigned'
                      CHECK (status IN ('Assigned','On the Way','Delivered','Failed')),
    assigned_at       TIMESTAMP    NOT NULL DEFAULT now(),
    delivered_at      TIMESTAMP,
    estimated_minutes INT          NOT NULL DEFAULT 30 CHECK (estimated_minutes > 0),
    CONSTRAINT chk_delivery_time
        CHECK (delivered_at IS NULL OR delivered_at >= assigned_at)
);