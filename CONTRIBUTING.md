# Welcome to Nautbody

Hello! So happy you're here, and thank you for wanting to contribute to Nautbody! Nautbody is a small project and still deeply in alpha, but issues and pull requests are welcome!

## Getting Started

To get started, you will need to have [uv](https://docs.astral.sh/uv/) and [just](https://github.com/casey/just) installed. Once you have those installed, you can run:

```bash
git clone https://github.com/<your-username>/nautbody.git
cd nautbody
just setup-commitable
```

That installs the commit and commit-msg hooks and is all you need before making a first commit. However, for the full development environment (installing backend or frontend dependencies, local models, environment variables, etc.) see [DEVELOPERS.md](DEVELOPERS.md).

## Committing, Branching, and Opening a Pull Request

Part of the minimum committable setup is pre-commit, which will fail if any of the following don't pass:

- Incorrect commit format
- Failed backend lint check
- Gitleaks, committed secrets

**The branch name is checked by CI when you open a pull request**, alongside both of the above. In order for a pull request to be accepted into `main`, it must pass the required CI checks that align with these items.

To create a branch, in your fork run a command _like_ the following:

```bash
git checkout -b feat/13-add-user-authentication
```

More information below on the rules for creating a branch.

### Commit Format and Branch Name

The following rules are enforced for commit messages, branch names, and pull requests:

- For commits, you must use the following convention: `<type of change>(#<id of issue>): <short summary title of change>`. Examples:
  - `feat(#13): add oxygen tracking endpoint`
  - `fix(#24): stop microphone on socket close`
- For branching, you must use the following convention: `<type of change>/<id of issue>-<short summary title of change>`. Examples:
  - `feat/13-add-oxygen-tracking`
  - `feat/24-Fix-Microphone-On-Close`

Valid types are `feat`, `fix`, `docs`, `refactor`, `test`, `build`, `chore`, and `revert`. **Run `just commit` to be prompted for each part.** Branch names are checked in the CI, so it won't be flagged in the pre-commit.

## Security

Please report vulnerabilities privately through the GitHub Security tab. Do not open a public issue to describe a security vulnerability. More in [SECURITY.md](SECURITY.md).
