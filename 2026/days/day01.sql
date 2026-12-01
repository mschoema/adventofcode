-- Day 1: Dusty Shed
--
-- Expects the psql variable :filename, an absolute path to the input file
-- (the server reads it). Run with `make run DAY=01`, tested by sql/day01.sql.

-- One row per line, numbered in input order.
-- CSV format with delimiter and quote bytes that never occur keeps each line raw.
CREATE TEMP TABLE input (n int GENERATED ALWAYS AS IDENTITY, line text);
COPY input (line) FROM :'filename' (FORMAT csv, DELIMITER E'\x01', QUOTE E'\x02');

CREATE TEMP TABLE data (id) AS (
	SELECT line::bigint FROM input
);

-- Placeholder: replace with the real query.
WITH t(id, c) AS (
	SELECT id, count(*)
	FROM data
	GROUP BY id
	ORDER BY count(*) DESC
	LIMIT 3
)
SELECT product(id) as part1
FROM t;


WITH t(id, c) AS (
	SELECT id, count(*)
	FROM data
	GROUP BY id
	ORDER BY count(*)
	LIMIT 3
)
SELECT product(id) as part2
FROM t;
