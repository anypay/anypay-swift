SOURCES := Package.swift Sources Tests

.PHONY: check lint format build test
check: lint build test

lint:
	swift format lint --strict --recursive $(SOURCES)

format:
	swift format --in-place --recursive $(SOURCES)

build:
	swift build

test:
	swift test
