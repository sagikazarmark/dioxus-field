set ignore-comments := true

# List the recipes.
[private]
default:
    @just --list --unsorted

# Run the CI jobs.
ci: fmt clippy test package doc audit deny

# Check formatting.
fmt:
    cargo fmt --all --check

# Run clippy.
clippy:
    cargo clippy --all-targets --locked -- --deny warnings

# Run the native test suite.
test:
    cargo test --all-targets --locked
    cargo test --doc --locked

# `cargo publish` without uploading, as the Release workflow packages: catches files missing from
# the package and dev-dependencies that `cargo publish` strips.
[doc("Build the published crate from its packaged sources.")]
package:
    cargo publish --dry-run --locked

# Build the documentation, denying rustdoc warnings.
[env("RUSTDOCFLAGS", "--deny warnings")]
doc:
    cargo doc --no-deps --locked

# Audit Cargo.lock for vulnerable crates.
audit:
    cargo audit

# Check advisories, bans, licenses and sources.
deny:
    cargo deny --locked check
