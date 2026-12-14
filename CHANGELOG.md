# Changelog

All notable changes to `dgcosenza/ffmpeg` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [9.1] - 2026-12-14

### Automated Daily Build
- Verified components: FFmpeg `9.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/ffmpeg@sha256:b538d7081bdc7028e5dbd7ec85b8063be891c7a717b306d276e7ed7122daf747` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
