# frontend

Node 20+ web app for demo-api. Toolchain is pinned in `package.json` (`engines.node`).

## Setup

From the repo root:

```sh
make install   # installs backend + runs `npm install` here
```

Or directly:

```sh
cd frontend
npm install
```

## Run

```sh
make web       # vite dev server with HMR on :3000
```

## Test

```sh
make test      # runs vitest from the repo root
```

## Layout

```
frontend/
├── src/             # App source (added next)
├── index.html
├── vite.config.js
├── package.json
└── README.md
```

No business logic yet — only scaffolding.
