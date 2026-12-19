## Native toolchain verification

Use CPython 3.14 in a clean checkout:

```sh
python scripts/verify.py
```

The verifier bootstraps published, hash-pinned `evok` and `evok-build` in a
temporary environment. The platform lock supplies `peaches` and the released
`requ` wheel. Verification includes syntax and lint checks, the strict unittest
suite, `peaches` coverage, and fresh installs of both exact distributions. The
distribution check also verifies the wheel RECORD and rebuilds from the sdist.
Reports include the tested Git commit.

Use `--mode tests` or `--mode distribution` to run only one part. For the extra
registry and repair check, use `--mode native` in a disposable checkout; it
deliberately damages the managed `requ` installation, then repairs it with
`evok sync`. Standard tools may be used for independent local comparisons;
they are not needed to run hosted verification.

The private controller verifies the reviewed PR commit on Ubuntu, Apple
silicon macOS, and Windows Server. The Wispsy Qualification App reports
the verified result against that commit.

The GitHub **Manual hosted verification** workflow uses the same verifier
and the closest hosted images. Its macOS lane uses Apple silicon and its
Windows image may differ from the private Windows Server installation.
On GitLab, open a branch pipeline manually and start the verification job.
Publication is a separate GitHub dispatch from a qualified protected tag.
