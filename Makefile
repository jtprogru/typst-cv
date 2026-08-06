SHELL := /bin/bash
.SHELLFLAGS := -o pipefail -ec

SRC ?= cv.typ
OUT ?= cv.pdf

.DEFAULT_GOAL := help

.PHONY: help prec build watch clean

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*## ' $(firstword $(MAKEFILE_LIST)) | awk 'BEGIN {FS = ":.*## "}; {printf "\033[36m%-16s\033[0m %s\n", $$1, $$2}'

prec:
	@command -v typst >/dev/null || { echo "typst not found"; exit 1; }

build: prec ## Compile cv.typ to PDF
	typst compile $(SRC) $(OUT)

watch: prec ## Watch cv.typ and rebuild on changes
	typst watch $(SRC) $(OUT)

clean: ## Remove build artifacts
	rm -f $(OUT)
