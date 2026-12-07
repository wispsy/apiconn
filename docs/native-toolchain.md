## Native toolchain qualification

The [native CI workflow](../.github/workflows/native.yml) exercises this checkout
with the pinned Evok and Peaches release candidates and published Evok Build
0.1.1. It verifies the development environment, runs Peaches syntax and
Wispsy Core v1 checks, executes the existing unittest suite with worker line
coverage, and independently installs both native build artifacts. It also\nchecks that requ resolves from PyPI and that sync repairs a damaged installation.
The reference [checks workflow](../.github/workflows/checks.yaml) continues to
validate the distribution and run the cross-platform unittest suite.
