## 2025-02-14 - Optimize restoration process for speed and idempotency

**Learning:** Restoration scripts in resource-constrained environments like Termux benefit significantly from avoiding redundant operations and minimizing network data transfer. Shallow clones (`--depth 1`) reduce disk usage and download time. Idempotency checks (e.g., `command -v`) prevent slow, unnecessary reinstallations.

**Action:** Always prefer shallow clones for one-off tool installations and include existence checks before triggering heavy package manager commands.

## 2026-03-04 - Optimize git and npm operations for faster restoration

**Learning:** Commands like `git clone` and `npm install` can be further optimized by using flags that reduce metadata transfer and silence unnecessary checks. These small wins accumulate to provide a noticeably faster restoration process in constrained environments.

**Action:** Use `--single-branch` for `git clone` alongside `--depth 1` to minimize data transfer. For `npm`, use `--no-audit`, `--no-fund`, and `--quiet` to speed up global package installations and reduce noise.
