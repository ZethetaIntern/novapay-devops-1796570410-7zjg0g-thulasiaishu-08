
-- EXPAND PHASE
-- Add new columns without removing existing columns.
-- Old application version can continue using full_name.

ALTER TABLE customers
ADD COLUMN first_name VARCHAR(100),
ADD COLUMN last_name VARCHAR(100);