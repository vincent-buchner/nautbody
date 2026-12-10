tooling := "uv run --project backend --only-group tooling"

# The bare minimum to get tooling for committing to repo
setup-commitable:
  uv sync --project backend --only-group tooling --inexact
  {{tooling}} pre-commit install
  {{tooling}} pre-commit install --hook-type commit-msg

# Sets up and installs deps for backend to work
setup-backend:
  uv sync --project backend

# Sets up the frontend deps as well as the required commitable pieces
# managed by uv
setup-frontend: setup-commitable
  pnpm --dir web install --frozen-lockfile

# Sets up both backend and frontend
setup: setup-backend setup-frontend

# Runs the frontend service dev server
run-frontend:
  pnpm --dir web dev

# Runs the backend service dev server
run-backend:
  PYTHONPATH=backend/src uv run --project backend uvicorn gateway.api.main:app --reload --reload-dir backend/src

# Runs the backend service CLI
run-cli:
  uv run --directory backend python src/gateway/cli/main.py

# Runs commit and commit msg walktrhough
commit:
  {{tooling}} cz commit

