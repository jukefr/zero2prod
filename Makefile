ci:	ci-rust-deps ci-cargo-deps ci-checks

ci-rust-deps:
	echo "Adding rust components...";
	rustup component add rustfmt;
	rustup component add clippy;

ci-cargo-deps:
	echo "Installing cargo components...";
	cargo install cargo-tarpaulin;
	cargo install cargo-audit;

ci-checks: ci-fmt ci-clippy ci-build ci-test ci-audit ci-tarpaulin

ci-fmt:
	echo "======================================================";
	echo " FMT";
	echo "======================================================";
	cargo fmt --all -- --check

ci-clippy:
	echo "======================================================";
	echo " CLIPPY";
	echo "======================================================";
	cargo clippy -- -D warnings

ci-build:
	echo "======================================================";
	echo " BUILD";
	echo "======================================================";
	cargo build

ci-test:
	echo "======================================================";
	echo " TEST";
	echo "======================================================";
	cargo test

ci-audit:
	echo "======================================================";
	echo " AUDIT";
	echo "======================================================";
	cargo audit

ci-tarpaulin:
	echo "======================================================";
	echo " TARPAULIN";
	echo "======================================================";
	cargo tarpaulin --ignore-tests

