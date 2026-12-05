-- SQL Anywhere AUTOINCREMENT -> PostgreSQL sequence default.
-- The draft keeps the original double precision type; only the value source changes.
-- Load order matters: load the rows, then set each sequence to max(column)+1.
--   SELECT setval('seq_<table>_<column>', COALESCE((SELECT max("<column>") FROM "<table>"), 0) + 1, false);
-- (3 columns found in the recovered schema.)

BEGIN;

CREATE SEQUENCE "seq_credit_report_shift_serial";
ALTER TABLE "credit_report" ALTER COLUMN "shift_serial" SET DEFAULT nextval('seq_credit_report_shift_serial');
ALTER SEQUENCE "seq_credit_report_shift_serial" OWNED BY "credit_report"."shift_serial";

CREATE SEQUENCE "seq_manufactures_manuf_serial";
ALTER TABLE "manufactures" ALTER COLUMN "manuf_serial" SET DEFAULT nextval('seq_manufactures_manuf_serial');
ALTER SEQUENCE "seq_manufactures_manuf_serial" OWNED BY "manufactures"."manuf_serial";

CREATE SEQUENCE "seq_shift_report_shift_serial";
ALTER TABLE "shift_report" ALTER COLUMN "shift_serial" SET DEFAULT nextval('seq_shift_report_shift_serial');
ALTER SEQUENCE "seq_shift_report_shift_serial" OWNED BY "shift_report"."shift_serial";

COMMIT;
