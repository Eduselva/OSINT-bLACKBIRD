SHELL=/usr/bin/env bash

USERNAME ?= johndoe
ARGS ?=

.PHONY: setup run demo clean clean-all

setup:
	@echo "Setting up Blackbird (cloning + venv + deps)"
	./run.sh

run:
	@echo "Running Blackbird for $(USERNAME)"
	./run.sh --username $(USERNAME) $(ARGS)

demo:
	@echo "Running demo for $(USERNAME) and saving result to blackbird/results/examples/"
	./scripts/scan_save.sh $(USERNAME) $(ARGS)


batch:
	@echo "Batch scanning from file or names (first arg)"
	@./scripts/batch_scan.sh $(USERNAME) -- $(ARGS)

interactive:
	@echo "Starting interactive scan"
	@./scripts/interactive_scan.sh

from-name:
	@echo "Search by Full Name (permute tokens into usernames)"
	@./scripts/from_name.sh "$(USERNAME)" $(ARGS)

clean:
	@echo "Removing virtual environment"
	rm -rf blackbird/.venv

clean-all: clean
	@echo "Removing results directory"
	rm -rf blackbird/results
