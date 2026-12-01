-- complain if script is sourced in psql, rather than via CREATE EXTENSION
\echo Use "CREATE EXTENSION aoc" to load this file. \quit

CREATE AGGREGATE product(bigint) (
    SFUNC = int8mul,
    STYPE = bigint,
    COMBINEFUNC = int8mul,   -- lets it run in parallel queries
    PARALLEL = SAFE
);
