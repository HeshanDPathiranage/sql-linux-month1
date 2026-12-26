
### 2. `sql/day01-pgexercises-basic.sql`
*(අද ඔයා run කරපු `dvdrental` verification query එකයි, `pgexercises.com` Basic queries ටිකයි වෙන වෙනම label කරලා තියෙන්නේ.)*

```sql
-- Day 01 (2026-12-26): PostgreSQL 18.7 Setup Check & PGExercises Basic Queries

-- ============================================================
-- Part A: Local PostgreSQL 18.7 — dvdrental Sample Database
-- ============================================================

-- Verify base tables only (15 tables; excludes the 7 views)
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- ============================================================
-- Part B: pgexercises.com — Country Club (cd schema)
-- ============================================================

-- 1. Retrieve everything from a table
SELECT *
FROM cd.facilities;

-- 2. Retrieve specific columns (facility name and member cost)
SELECT name, membercost
FROM cd.facilities;

-- 3. Filter rows with multiple conditions (fee > 0 and < 1/50th of monthly maintenance)
-- Note: Using 50.0 prevents integer division truncation in general SQL queries.
SELECT facid, name, membercost, monthlymaintenance
FROM cd.facilities
WHERE membercost > 0
  AND membercost < (monthlymaintenance / 50.0);

-- 4. Pattern matching with LIKE (all facilities containing 'Tennis')
-- Note: Watch out for trailing commas before FROM.
SELECT *
FROM cd.facilities
WHERE name LIKE '%Tennis%';
