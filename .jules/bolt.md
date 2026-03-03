## 2025-02-14 - Optimize restoration process for speed and idempotency

**Learning:** Restoration scripts in resource-constrained environments like Termux benefit significantly from avoiding redundant operations and minimizing network data transfer. Shallow clones (`--depth 1`) reduce disk usage and download time. Idempotency checks (e.g., `command -v`) prevent slow, unnecessary reinstallations.

**Action:** Always prefer shallow clones for one-off tool installations and include existence checks before triggering heavy package manager commands.
