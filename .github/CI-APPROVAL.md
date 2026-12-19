# CI 🍑 approval

The private controller qualifies the maintainer-reviewed PR head against
its current base. GitHub requires the Wispsy Qualification App's result on
that exact head.

Run **Manual hosted verification** or **Native toolchain** explicitly from
Actions when hosted verification is useful. The `ci-approval` environment
controls the manual verification jobs.

On GitLab, explicitly create a branch pipeline and start the manual job.
Mirror pushes do not start jobs. PyPI publication is a separate, opt-in GitHub
dispatch on a protected version tag.
