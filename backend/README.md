# backend

Python 3.11+ service for demo-api. Toolchain is pinned in `pyproject.toml`.

## Setup

From the repo root:

```sh
make install   # creates .venv and installs backend + dev deps
```

Or directly:

```sh
cd backend
python3 -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"
```

## Run

```sh
make api       # uvicorn with --reload on :8000
```

## Test

```sh
make test      # runs pytest from the repo root
```

## Layout

```
backend/
├── app/             # FastAPI application package (added next)
├── tests/           # pytest suite (added next)
├── pyproject.toml
└── README.md
```

No business logic yet — only scaffolding.
