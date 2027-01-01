# ADR 0001: Run as a composite action

## Status

Accepted

## Context

A Docker action builds its image on every run, and the image only downloaded one binary.

## Decision

A composite action downloads the release binary for the runner's architecture and verifies it against the release's `checksums.txt`.

## Alternatives considered

- Docker action: slower, and needs an Alpine base image to maintain
- Checksums pinned in the repository: Renovate's version bumps would fail until updated by hand

## Consequences

- No image build, and arm64 runners work
- The checksum detects a corrupt download, not a compromised upstream release

## Related

- [action.yml](../../action.yml)
