-- Structural validation for the PostgreSQL target. Every row prints expected vs actual.
-- Run after schema_postgres_draft.sql, schema_indexes_postgres.sql and schema_sequences_postgres.sql.
-- "ok" = true means the loaded schema matches the recovered source schema.

WITH expected(name, value) AS (
  VALUES ('tables',               315),
         ('columns',              4997),
         ('primary_keys',         296),
         ('foreign_keys',         473),
         ('explicit_indexes',     23),
         ('tables_without_pk',    19)
),
actual(name, value) AS (
  SELECT 'tables',            count(*) FROM information_schema.tables
   WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
  UNION ALL
  SELECT 'columns',           count(*) FROM information_schema.columns WHERE table_schema = 'public'
  UNION ALL
  SELECT 'primary_keys',      count(*) FROM pg_constraint c JOIN pg_class r ON r.oid = c.conrelid
                                JOIN pg_namespace n ON n.oid = r.relnamespace
   WHERE c.contype = 'p' AND n.nspname = 'public'
  UNION ALL
  SELECT 'foreign_keys',      count(*) FROM pg_constraint c JOIN pg_class r ON r.oid = c.conrelid
                                JOIN pg_namespace n ON n.oid = r.relnamespace
   WHERE c.contype = 'f' AND n.nspname = 'public'
  UNION ALL
  SELECT 'explicit_indexes',  count(*) FROM pg_indexes i
   WHERE i.schemaname = 'public' AND i.indexname NOT LIKE 'pk_%'
  UNION ALL
  SELECT 'tables_without_pk', count(*) FROM information_schema.tables t
   WHERE t.table_schema = 'public' AND t.table_type = 'BASE TABLE'
     AND NOT EXISTS (SELECT 1 FROM pg_constraint c
                      JOIN pg_class r ON r.oid = c.conrelid
                      JOIN pg_namespace n ON n.oid = r.relnamespace
                     WHERE c.contype = 'p' AND n.nspname = 'public'
                       AND r.relname = t.table_name)
)
SELECT e.name, e.value AS expected, a.value AS actual, (e.value = a.value) AS ok
  FROM expected e LEFT JOIN actual a USING (name)
 ORDER BY e.name;

-- Table-level spot checks: these must all return zero rows.
-- 1) columns the source marks NOT NULL but the target allows NULL
--    (compare information_schema against data/schema/schema.csv; see 03-database-postgresql.md)
-- 2) foreign keys present in the source but missing in the target
--    (compare data/schema/schema_foreign_keys.csv with pg_constraint)
-- 3) row counts that differ from reconciliation_rowcounts_sqlanywhere.sql.

