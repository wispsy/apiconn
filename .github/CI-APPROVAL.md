# CI 🍑 approval

On an open PR to main, GitHub creates the four required check records and
waits for review of the `ci-approval` environment before assigning runners.
Review the exact PR head, open **Checks**, and use **Review deployments** on
the **Checks** run only when ready to start verification. The environment
has no release secrets. Do not approve unreviewed PRs.

Pushes to main do not start checks. The supplementary **Native toolchain**
workflow can be run explicitly from Actions. A direct workflow dispatch
does not satisfy the main branch's required GitHub checks.

On GitLab, explicitly create a branch pipeline and start the manual job.
Mirror pushes do not start jobs. PyPI publication is a separate, opt-in GitHub
dispatch on a protected version tag.
