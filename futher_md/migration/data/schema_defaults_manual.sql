-- Non-literal defaults that schema_postgres_draft.sql intentionally dropped.
-- Mapping is INFERRED from SQL Anywhere 9 semantics; confirm against the live catalogue.
--   current timestamp -> CURRENT_TIMESTAMP
--   timestamp         -> CURRENT_TIMESTAMP   (SQL Anywhere DEFAULT timestamp = current date/time)
--   today(*)          -> CURRENT_DATE

BEGIN;

ALTER TABLE "branch_items" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: current timestamp
ALTER TABLE "branch_items_temp" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: current timestamp
ALTER TABLE "item_new" ALTER COLUMN "download_time" SET DEFAULT CURRENT_TIMESTAMP;   -- source: current timestamp
ALTER TABLE "newcodes" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: current timestamp
ALTER TABLE "promotion" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: timestamp
ALTER TABLE "promotion_temp" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: timestamp
ALTER TABLE "purchase_order_header" ALTER COLUMN "po_date_from_issue" SET DEFAULT CURRENT_DATE;   -- source: today(*)
ALTER TABLE "purchase_order_header" ALTER COLUMN "po_date_to_issue" SET DEFAULT CURRENT_DATE;   -- source: today(*)
ALTER TABLE "quta" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: current timestamp
ALTER TABLE "shortcut_setup" ALTER COLUMN "sec_update_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: timestamp
ALTER TABLE "shortcut_setup" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: timestamp
ALTER TABLE "updated_items" ALTER COLUMN "time" SET DEFAULT CURRENT_TIMESTAMP;   -- source: current timestamp
ALTER TABLE "updated_items" ALTER COLUMN "sec_insert_date" SET DEFAULT CURRENT_TIMESTAMP;   -- source: current timestamp

COMMIT;
