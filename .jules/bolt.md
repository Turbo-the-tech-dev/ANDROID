## 2026-03-02 - [Restore Script Optimization]
**Learning:** In resource-constrained environments like Termux (Android), global npm installations and full git clones are major bottlenecks. Redundant file operations (e.g., copying files over themselves after extraction) also add unnecessary overhead.
**Action:** Always use shallow clones (--depth 1) for one-off tool installations and implement idempotency checks (e.g., 'command -v tool') for global package managers like npm to avoid expensive re-installations.
