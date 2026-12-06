# Developer Guide

- [Getting Started](#getting-started)
  - [Installing Dependencies](#installing-dependencies)
    - [Frontend Dependencies](#frontend-dependencies)
    - [Backend Dependencies](#backend-dependencies)
- [Local Development](#local-development)
  - [Fork the repo](#fork-the-repo)
  - [Clone the repo](#clone-the-repo)
- [Creating Pull Request](#creating-pull-request)
- [Issue Assignment](#issue-assignment)

## Getting Started

Thank you for your interest in Nautbody! This document will help you set up your development environment.

If you haven't already, read [CONTRIBUTING.md](CONTRIBUTING.md) first. It covers the branch, commit, and pull request rules.

### Installing Dependencies

All of the dependencies are managed by [uv](https://docs.astral.sh/uv/) for the backend and [pnpm](https://pnpm.io/) for the frontend. You will need both installed, plus [just](https://github.com/casey/just).

To install both backend and frontend dependencies, run the following command in the root of the repo:

```bash
just setup
```

That runs the backend sync, the frontend install, and the `setup-commitable` recipe for you. If you only need one side, use the instructions below.

#### Frontend Dependencies

The web client lives in `web/` and needs Node with pnpm:

```bash
just setup-frontend
```

This installs the committable tooling and then runs `pnpm --dir web install --frozen-lockfile`. If you'd rather work inside the folder, `cd web && pnpm install` works too.

#### Backend Dependencies

The backend lives in `backend/` and needs Python 3.14, which uv downloads for you from `backend/.python-version`. No system Python setup required.

```bash
just setup-backend
```

This runs `uv sync --project backend` and puts the virtual environment in `backend/.venv`. The first sync is large (torch and the audio models), so give it a few minutes.

You'll also need a `.env` file. Currently, we only use Groq as the LLM provider, so you'll need to set the Groq key.

```bash
GROQ_API_KEY=your-key-here
```

The backend loads it with `load_dotenv()`, and it's already gitignored.

## Local Development

### Fork the repo

Fork [vincent-buchner/nautbody](https://github.com/vincent-buchner/nautbody) to your own account with the **Fork** button. That fork is where you'll push branches; pull requests still go to the original repo.

### Clone the repo

Clone your fork, then set up the dependencies:

```bash
git clone https://github.com/<your-username>/nautbody.git
cd nautbody
just setup
```

## Creating Pull Request

Branch off `main` and follow the naming and commit rules in [CONTRIBUTING.md](CONTRIBUTING.md). `just commit` will prompt you through the commit format if you don't want to type it by hand.

When you open the pull request:

- Target `main` on the original repo, not your fork.
- Keep it focused. Small, single-purpose pull requests are much easier to review.
- Make sure the required checks pass: `check-commits`, `check-branch-name`, and one approving review.

## Issue Assignment

Browse the [Issues](https://github.com/vincent-buchner/nautbody/issues) tab and look for something you'd like to work on. If you're new, the `good first issue` label is a good place to start.

Once you've picked an issue, comment on it saying you'd like to take it on and wait for a maintainer to assign it to you before you start writing code. That keeps two people from building the same thing at the same time.

If the issue is already assigned, it's still worth asking, as sometimes the assignee has moved on, but please don't open a pull request for it unannounced.

If you have found a bug that isn't filed yet, open an issue first so we can talk about the approach before you spend time on it. Security issues are the exception: report those privately following [SECURITY.md](SECURITY.md) instead.
