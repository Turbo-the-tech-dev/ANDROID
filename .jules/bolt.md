## 2025-02-14 - Optimize restoration process for speed and idempotency

**Learning:** Restoration scripts in resource-constrained environments like Termux benefit significantly from avoiding redundant operations and minimizing network data transfer. Shallow clones (`--depth 1`) reduce disk usage and download time. Idempotency checks (e.g., `command -v`) prevent slow, unnecessary reinstallations.

**Action:** Always prefer shallow clones for one-off tool installations and include existence checks before triggering heavy package manager commands.

## 2026-03-08 - Maximize efficiency of Git and NPM operations in restoration scripts

**Learning:** Beyond shallow clones, Git operations can be further slimmed down using `--single-branch` and `--no-tags` to minimize metadata overhead. For global NPM installations in resource-constrained environments, flags like `--no-audit`, `--no-fund`, and `--omit=optional` significantly reduce network traffic and execution time by skipping non-essential checks and packages.

**Action:** When optimizing setup/restoration scripts, combine specific Git metadata flags and lean NPM installation flags to maximize performance gains.
