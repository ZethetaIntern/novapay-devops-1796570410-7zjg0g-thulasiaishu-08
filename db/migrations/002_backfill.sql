
-- BACKFILL PHASE
-- Populate the new columns while old column remains available.

UPDATE customers
SET
    first_name = split_part(full_name, ' ', 1),
    last_name = CASE
        WHEN position(' ' IN full_name) > 0
        THEN substring(full_name FROM position(' ' IN full_name) + 1)
        ELSE ''
    END
WHERE first_name IS NULL;