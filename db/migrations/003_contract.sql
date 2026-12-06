
-- CONTRACT PHASE
-- Run ONLY after the application has been updated
-- to read and write first_name and last_name.
-- Confirm backups and validate data before running.

ALTER TABLE customers
DROP COLUMN full_name;