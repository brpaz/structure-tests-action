# ADR 0001: Run as a composite action

## Status

Accepted

## Context

A Docker action builds its image on every run, and the image only downloaded one binary.

## Decision

A composite action downloads the release binary for the runner's architecture and verifies it against a SHA-256 pinned in `action.yml`. Renovate updates each version together with its checksum.

## Alternatives considered

- Docker action: slower, and needs an Alpine base image to maintain
- Verifying against the release's `checksums.txt`: a replaced release asset would pass

## Consequences

- No image build, and arm64 runners work
- A corrupt download or a replaced release asset fails the run
- A version is pinned once per architecture

## Related

- [action.yml](../../action.yml)
