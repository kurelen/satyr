.PHONY: all build release run test test-verbose check fmt format fmt-check lint clippy clippy-strict fix doc doc-all clean

all: build

build:
	cargo build

release:
	cargo build --release

run:
	cargo run

run-release:
	cargo run --release

test:
	cargo test

test-verbose:
	cargo test -- --nocapture

check:
	cargo check

fmt format:
	cargo fmt

fmt-check:
	cargo fmt -- --check

lint clippy:
	cargo clippy

clippy-strict:
	cargo clippy -- -W clippy::pedantic

fix:
	cargo fix --allow-dirty --allow-staged
	cargo clippy --fix --allow-dirty --allow-staged

doc:
	cargo doc --no-deps --document-private-items --open

doc-all:
	cargo doc --document-private-items --open

clean:
	cargo clean

help:
	@echo ""
	@echo ""
	@echo "Build Commands:"
	@echo "  make build         Build project in debug mode"
	@echo "  make release       Build optimized release version"
	@echo "  make run           Build and run in debug mode"
	@echo "  make run-release   Build and run in release mode"
	@echo "  make clean         Remove build artifacts"
	@echo ""
	@echo "Testing:"
	@echo "  make test          Run all tests"
	@echo "  make test-verbose  Run tests with output"
	@echo "  make check         Quick compile check"
	@echo "  make bench         Run benchmarks"
	@echo ""
	@echo "Code Quality:"
	@echo "  make fmt           Format code with rustfmt"
	@echo "  make fmt-check     Check if code is formatted"
	@echo "  make lint          Run clippy linter"
	@echo "  make clippy-strict Run clippy with pedantic warnings"
	@echo "  make fix           Auto-fix clippy warnings"
	@echo "  make ci            Run all CI checks (fmt, clippy, test)"
	@echo ""
	@echo "Documentation:"
	@echo "  make doc           Generate and open documentation"
	@echo "  make doc-all       Generate docs including dependencies"
	@echo ""
	@echo "Advanced (requires additional tools):"
	@echo "  make watch         Auto-rebuild on changes (cargo-watch)"
	@echo "  make expand        Show macro expansions (cargo-expand)"
	@echo "  make audit         Security audit (cargo-audit)"
	@echo ""
	@echo "Project Specific:"
	@echo "  make submit        Create zip-File for submission"
	@echo "  make verify        Build release and run Python checker"
