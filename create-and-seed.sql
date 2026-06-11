-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
 
\c library_db;


-- ============================================================
-- Step 2: Create the table
-- ============================================================
DROP TABLE IF EXISTS books;
 
CREATE TABLE books (
  id          SERIAL PRIMARY KEY,
  title       VARCHAR(255) NOT NULL,
  author      VARCHAR(150) NOT NULL,
  genre       VARCHAR(80) NOT NULL,
  isbn        VARCHAR(20) UNIQUE NOT NULL,
  year_published INTEGER NOT NULL,
  page_count  INTEGER NOT NULL,
  copies_available INTEGER NOT NULL DEFAULT 1,
  rating      NUMERIC(3, 2),
  available   BOOLEAN NOT NULL DEFAULT TRUE
);


-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================
INSERT INTO books (title, author, genre, isbn, year_published, page_count, copies_available, rating, available)
VALUES
  ('The Great Gatsby',          'F. Scott Fitzgerald', 'Fiction',        '978-0-7432-7356-5',  1925, 180,  3, 4.10, TRUE),
  ('To Kill a Mockingbird',     'Harper Lee',          'Fiction',        '978-0-0612-3520-5',  1960, 336,  5, 4.80, TRUE),
  ('1984',                      'George Orwell',       'Dystopian',      '978-0-4523-2823-9',  1949, 328,  4, 4.70, TRUE),
  ('Sapiens',                   'Yuval Noah Harari',   'Non-Fiction',    '978-0-0624-0552-2',  2011, 443,  2, 4.40, TRUE),
  ('Dune',                      'Frank Herbert',       'Science Fiction','978-0-4410-1359-7',  1965, 412,  6, 4.60, TRUE),
  ('The Hobbit',                'J.R.R. Tolkien',      'Fantasy',        '978-0-3453-3968-3',  1937, 310,  7, 4.75, TRUE),
  ('Educated',                  'Tara Westover',       'Memoir',         '978-0-3995-9050-4',  2018, 334,  3, 4.50, TRUE),
  ('Atomic Habits',             'James Clear',         'Self-Help',      '978-0-7352-1129-2',  2018, 320,  8, 4.90, TRUE),
  ('The Catcher in the Rye',    'J.D. Salinger',       'Fiction',        '978-0-3168-7651-8',  1951, 214,  2, 3.80, FALSE),
  ('Thinking, Fast and Slow',   'Daniel Kahneman',     'Non-Fiction',    '978-0-3743-5631-2',  2011, 499,  1, 4.60, TRUE);