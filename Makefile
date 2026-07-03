# demo-api — top-level task runner
#
# All commands are no-ops (or friendly prints) until backend/frontend land
# real code. They are wired up so a clean clone can `make install` → `make api`
# / `make web` / `make test` without touching tool versions by hand.

PYTHON       ?= python3
NODE         ?= node
NPM          ?= npm

BACKEND_DIR  := backend
FRONTEND_DIR := frontend
TESTS_DIR    := tests

# Use the backend venv if it exists; fall back to the system interpreter.
VENV         := $(BACKEND_DIR)/.venv
PY           := $(VENV)/bin/python
PIP          := $(VENV)/bin/pip

API_PORT     ?= 8000
WEB_PORT     ?= 3000

.PHONY: help install api web test clean

help: ## Show this help.
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

install: ## Install backend (venv + deps) and frontend (npm install) deps.
	@if [ -d "$(BACKEND_DIR)" ]; then \
		test -d "$(VENV)" || $(PYTHON) -m venv "$(VENV)"; \
		$(PIP) install --upgrade pip; \
		if [ -f "$(BACKEND_DIR)/pyproject.toml" ]; then \
			$(PIP) install -e "$(BACKEND_DIR)"; \
		elif [ -f "$(BACKEND_DIR)/requirements.txt" ]; then \
			$(PIP) install -r "$(BACKEND_DIR)/requirements.txt"; \
		fi; \
	fi
	@if [ -d "$(FRONTEND_DIR)" ] && [ -f "$(FRONTEND_DIR)/package.json" ]; then \
		cd "$(FRONTEND_DIR)" && $(NPM) install; \
	fi
	@echo "✓ install complete"

api: ## Run the backend dev server on $(API_PORT).
	@if [ ! -d "$(VENV)" ]; then echo "✗ run 'make install' first" >&2; exit 1; fi
	@if [ ! -f "$(BACKEND_DIR)/app/main.py" ]; then \
		echo "✗ $(BACKEND_DIR)/app/main.py not found — backend not yet implemented" >&2; exit 1; \
	fi
	cd "$(BACKEND_DIR)" && $(PY) -m uvicorn app.main:app --reload --port $(API_PORT)

web: ## Run the frontend dev server on $(WEB_PORT).
	@if [ ! -d "$(FRONTEND_DIR)/node_modules" ]; then echo "✗ run 'make install' first" >&2; exit 1; fi
	cd "$(FRONTEND_DIR)" && $(NPM) run dev -- --port $(WEB_PORT)

test: ## Run backend pytest + frontend test suite.
	@if [ -d "$(BACKEND_DIR)" ] && [ -d "$(VENV)" ]; then \
		cd "$(BACKEND_DIR)" && $(PY) -m pytest; \
	else \
		echo "  (backend not installed — skipping pytest)"; \
	fi
	@if [ -d "$(FRONTEND_DIR)" ] && [ -d "$(FRONTEND_DIR)/node_modules" ]; then \
		cd "$(FRONTEND_DIR)" && $(NPM) test -- --watch=false; \
	else \
		echo "  (frontend not installed — skipping npm test)"; \
	fi
	@echo "✓ test complete"

clean: ## Remove build artefacts and venv/node_modules.
	rm -rf "$(VENV)" "$(FRONTEND_DIR)/node_modules"
	find . -type d -name __pycache__ -prune -exec rm -rf {} +