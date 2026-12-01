CREATE EXTENSION aoc;

-- directory paths are passed to us in environment variables
\getenv abs_srcdir PG_ABS_SRCDIR

-- Run the solution on the example from the puzzle text. Its text is not
-- echoed, so only the answers are compared. Expected part 1: 186276.
\set filename :abs_srcdir '/data/day01.data'
\set solution :abs_srcdir '/days/day01.sql'
\set ECHO none
\i :solution
\set ECHO all
