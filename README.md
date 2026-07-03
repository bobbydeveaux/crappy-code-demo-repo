# demo-api

Monorepo for the demo API project. Backend (Python) + frontend (Node) live side-by-side under a shared toolchain.

## Layout

```
demo-api/
├── backend/   # Python 3.11+ service
├── frontend/  # Node 20+ web app
├── docs/      # Project documentation
├── tests/     # Cross-cutting / integration tests
├── Makefile   # Common commands
└── README.md
```

## Prerequisites

- Python 3.11 or newer
- Node.js 20 or newer
- GNU Make

Check your versions:

```sh
python3 --version
node --version
make --version
```

## Quick start (clean clone)

```sh
git clone <repo-url> demo-api
cd demo-api

make install   # set up backend venv + frontend deps
make api       # run the backend on http://localhost:8000
make web       # run the frontend on http://localhost:3000
make test      # run all test suites
```

Open both URLs once both services are running.

## Common commands

| Command        | What it does                                            |
| -------------- | ------------------------------------------------------- |
| `make install` | Create `backend/.venv`, install backend + frontend deps |
| `make api`     | Run the backend (FastAPI/uvicorn, hot-reload)           |
| `make web`     | Run the frontend (Vite dev server, hot-reload)          |
| `make test`    | Run backend pytest suite and frontend test suite        |

## Toolchain

- **Backend**: Python 3.11+ — pinned in `backend/pyproject.toml`.
- **Frontend**: Node 20+ — pinned in `frontend/package.json` (`engines.node`).

## Status

Scaffolding only — no business logic yet. See `docs/` and per-service READMEs as they land.