EXTENSION = aoc
MODULE_big = aoc
OBJS = aoc.o
DATA = aoc--1.0.sql

REGRESS = day01

# stamp file of the run and example targets below
EXTRA_CLEAN = .installed

PG_CONFIG ?= pg_config
PGXS := $(shell $(PG_CONFIG) --pgxs)
include $(PGXS)

# make run [DAY=NN]:     run days/dayNN.sql on the puzzle input, data/dayNN.input
# make example [DAY=NN]: run days/dayNN.sql on the example, data/dayNN.data
# DAY defaults to today. Both run in the $(AOC_DB) database, with a freshly
# installed and recreated extension.
DAY ?= $(shell date +%d)
AOC_DB ?= aoc
PSQL = $(bindir)/psql -X -q -v ON_ERROR_STOP=1

run: INPUT = data/day$(DAY).input
example: INPUT = data/day$(DAY).data

# Install only when something changed since the last install.
.installed: $(shlib) $(EXTENSION).control $(DATA)
	$(MAKE) install
	@touch $@

.PHONY: run example
run example: .installed
	@test -f $(INPUT) || { echo "missing $(INPUT)" >&2; exit 1; }
	@$(PSQL) -d postgres -Atc "SELECT 1 FROM pg_database WHERE datname = '$(AOC_DB)'" | grep -q 1 || $(bindir)/createdb $(AOC_DB)
	@$(PSQL) -d $(AOC_DB) -c 'SET client_min_messages = warning' -c 'DROP EXTENSION IF EXISTS aoc CASCADE' -c 'CREATE EXTENSION aoc'
	@$(PSQL) -d $(AOC_DB) -v filename='$(CURDIR)/$(INPUT)' -f days/day$(DAY).sql
