-- Column layout for the customer table.
-- One row is one customer, not one order.
-- The notebook recreates this table from cleaned_customer.csv.
-- previous_purchases is a count stored on the row. It is not an order history.

CREATE TABLE IF NOT EXISTS customer (
    customer_id INTEGER PRIMARY KEY,
    age INTEGER NOT NULL,
    gender TEXT NOT NULL,
    item_purchased TEXT NOT NULL,
    category TEXT NOT NULL,
    purchase_amount NUMERIC(10, 2) NOT NULL,
    location TEXT NOT NULL,
    size TEXT NOT NULL,
    color TEXT NOT NULL,
    season TEXT NOT NULL,
    review_rating NUMERIC(3, 2) NOT NULL,
    subscription_status TEXT NOT NULL,
    shipping_type TEXT NOT NULL,
    discount_applied TEXT NOT NULL,
    previous_purchases INTEGER NOT NULL,
    payment_method TEXT NOT NULL,
    frequency_of_purchases TEXT NOT NULL,
    age_group TEXT NOT NULL,
    purchase_frequency_days INTEGER NOT NULL,
    purchase_cadence TEXT NOT NULL,
    customer_segment TEXT NOT NULL
);
