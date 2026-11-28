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

commit:
  {{tooling}} cz commit

