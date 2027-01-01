set lazy
set default-list
set ignore-comments

# Run the CI jobs.
ci: check-workflows fmt clippy test doc audit deny

# Check formatting.
fmt:
    cargo fmt --all --check

# Run clippy.
clippy:
    cargo clippy --all-targets --all-features --locked -- --deny warnings

# Run the native test suite.
test:
    cargo test --all-features --locked

# Build the documentation.
[env("RUSTDOCFLAGS", "--deny warnings")]
doc:
    cargo doc --all-features --no-deps --locked

# Audit Cargo.lock for vulnerable crates.
audit:
    cargo audit

# Check dependency advisories, bans, licenses and sources.
deny:
    cargo deny --all-features --locked check

# Validate GitHub Actions workflows.
check-workflows:
    actionlint .github/workflows/*.yaml
