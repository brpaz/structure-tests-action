# AGENTS.md

Run Container Structure Tests against Docker images

Composite GitHub Action.

## Commands

Run inside the devenv shell: `devenv shell -- <command>`. `task --list` shows all tasks.

- `task lint`: shell scripts
- `task lint:actions`: action and workflows
- `task test`: run the script against an alpine image (needs Docker)

Before finishing a change, run `task ci`.

## Conventions

- `action.yml` is the public interface: document input and output changes in `README.md`.
- Pass inputs to scripts through `env`, never by interpolating `${{ }}` into `run`.
- Pin actions to a commit SHA with the version in a comment.

## Boundaries

- Commits and PR titles follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).
- Renovate updates dependency versions. Do not bump them unless asked.
- Never commit secrets or `.env` files with real values.

## Docs

- [Contributing](CONTRIBUTING.md): setup, workflow, releases
- [Architecture decisions](docs/adr/README.md): record significant decisions here
