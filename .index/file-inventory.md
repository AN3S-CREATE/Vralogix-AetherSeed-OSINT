# File inventory (focused)

| Path | Purpose | Status |
| ------ | --------- | -------- |
| `.github/workflows/mirror.yml` | Auto-mirror main+tags from AN3S-CREATE to veralogix + AN3S-at-CREATE | Active |
| `.github/workflows/ci.yml` | Lint, mypy, pytest, alembic CI | Active |
| `scripts/push_all.ps1` / `push_all.sh` | Manual push to canonical + sister remotes | Active |
| `aetherseed/core/seeding/engine.py` | Seed proposal + HITL approve/reject | Active |
| `aetherseed/core/acquisition/fetcher.py` | Static httpx fetcher with retries + rate limit | Active |
| `aetherseed/core/acquisition/ratelimit.py` | Per-host delay + global semaphore | Active |
| `aetherseed/core/acquisition/security.py` | SSRF resolve/validate | Active |
| `aetherseed/core/interfaces.py` | Protocols / swap seams | Active |
| `tests/test_seeding.py` | Seeding gate, approval, dedup, reject | Active |
| `tests/test_fetcher.py` | HttpxFetcher respx tests | Active |
| `ARCHITECTURE.md` | Canonical architecture doc | Active |
| `CLAUDE.md` | Agent/contributor rules (incl. mirror topology) | Active |
