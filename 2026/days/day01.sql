-- Day 1: Dusty Shed
--
-- Expects the psql variable :filename, an absolute path to the input file
-- (the server reads it). Run with `make run DAY=01`, tested by sql/day01.sql.

-- One row per line, numbered in input order.
-- CSV format with delimiter and quote bytes that never occur keeps each line raw.
CREATE TEMP TABLE input (n int GENERATED ALWAYS AS IDENTITY, line text);
COPY input (line) FROM :'filename' (FORMAT csv, DELIMITER E'\x01', QUOTE E'\x02');

CREATE TEMP TABLE counts (id, c) AS (
	SELECT line::bigint, count(*)
	FROM input
	GROUP BY 1
);

WITH t(id) AS (
	SELECT id
	FROM counts
	ORDER BY c DESC
	LIMIT 3
)
SELECT product(id) AS part1
FROM t;

WITH t(id) AS (
	SELECT id
	FROM counts
	ORDER BY c
	LIMIT 3
)
SELECT product(id) AS part2
FROM t;
