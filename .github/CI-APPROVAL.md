# CI approval pilot

On an open PR to main, GitHub creates the existing four required check records
and waits for review of the `ci-approval` environment before assigning runners.
Review the PR head, open **Checks**, and use **Review deployments** on the
**Checks** run to let jobs start. This environment is for verification only and
has no release secrets. Do not approve unreviewed PRs.

Pushes to main do not start checks. The native toolchain profile can be run
explicitly from Actions. A direct workflow dispatch is useful for supplemental
verification, but does not satisfy the main branch's required GitHub checks.
The release workflow is a separate opt-in dispatch on a version tag. GitLab
does not allocate a runner on mirror pushes.
