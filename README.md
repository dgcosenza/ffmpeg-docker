# FFmpeg for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/ffmpeg-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/ffmpeg-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18144/badge)](https://www.bestpractices.dev/projects/18144)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fffmpeg%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fffmpeg%2Fsupply-chain.json)](https://github.com/dgcosenza/ffmpeg-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fffmpeg%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/ffmpeg-docker?label=version&logo=github)](https://github.com/dgcosenza/ffmpeg-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/ffmpeg-docker?label=released&logo=github)](https://github.com/dgcosenza/ffmpeg-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/ffmpeg-docker?logo=github)](https://github.com/dgcosenza/ffmpeg-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/ffmpeg?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/ffmpeg)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/ffmpeg/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/ffmpeg)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/pkgs/container/ffmpeg)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/ffmpeg-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://git.ffmpeg.org/gitweb/ffmpeg.git/blob/HEAD:/LICENSE.md)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/ffmpeg-docker?logo=github)](https://github.com/dgcosenza/ffmpeg-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Media & Smart Home):** Pure open-source multimedia transcoding, streaming, and conversion CLI (FFmpeg 9) compiled with x264, x265, VP9, AV1 (SVT-AV1/dav1d), Opus, and VAAPI hardware acceleration.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of pure open-source [FFmpeg 9](https://ffmpeg.org/) (`ffmpeg` + `ffprobe`) compiled with `libx264`, `libx265`, `libvpx`, `libaom`, `libdav1d`, `libsvtav1`, `libopus`, `libvorbis`, `libmp3lame`, `libwebp`, `libass`, OpenSSL, and VAAPI (zero `--enable-nonfree` codecs). Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/ffmpeg`](https://hub.docker.com/r/dgcosenza/ffmpeg)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/ffmpeg`](https://github.com/dgcosenza/ffmpeg-docker/pkgs/container/ffmpeg) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/ffmpeg`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/ffmpeg-docker`](https://github.com/dgcosenza/ffmpeg-docker)
- **Upstream Application:** [`FFmpeg/FFmpeg`](https://ffmpeg.org/) (`GPL-2.0-or-later`)

---

## Overview

`dgcosenza/ffmpeg` compiles official SHA-256-verified FFmpeg 9 source releases natively on `linux/amd64` and `linux/arm64`:

- **100% open-source codecs:** Built with `--enable-gpl --enable-version3` and strictly without `--enable-nonfree`.
- **Sandbox-ready transcoding:** Runs as `USER ffmpeg` (`1000:1000`), verified under `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| FFmpeg | `9.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 67.0 MB, arm64: 67.9 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/ffmpeg@sha256:a37c968490bd755dafd85508dbda97fb2765df24867da2a99c8d3744f1ec63b9` |
| GHCR mirror | `ghcr.io/dgcosenza/ffmpeg@sha256:a37c968490bd755dafd85508dbda97fb2765df24867da2a99c8d3744f1ec63b9` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/ffmpeg@sha256:a37c968490bd755dafd85508dbda97fb2765df24867da2a99c8d3744f1ec63b9` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-113351`, `CVE-2026-115506`, `CVE-2026-117610`, `CVE-2026-118370`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-137992` (+12 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/ffmpeg`), **GHCR** (`ghcr.io/dgcosenza/ffmpeg`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/ffmpeg`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/ffmpeg-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `9.1-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `9.1`) | Moving | Latest Debian 13 rebuild of that FFmpeg release. |
| `9` | Moving | Latest verified FFmpeg 9.x build. |
| `latest` | Moving | Latest verified FFmpeg build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/ffmpeg:9.1@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/ffmpeg:9.1@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/ffmpeg:9.1@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | H.264/Opus → VP9/WebM transcode smoke-tested under `--network none --read-only --cap-drop ALL`, Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | H.264/Opus → VP9/WebM transcode smoke-tested under `--network none --read-only --cap-drop ALL`, Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  -v "$(pwd):/work" \
  dgcosenza/ffmpeg:latest -i /work/input.mp4 -c:v libsvtav1 -c:a libopus /work/output.mkv
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/ffmpeg-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Volumes & Optional Hardware Acceleration

| Resource | Details | Purpose |
| --- | --- | --- |
| `/work` | Owner `ffmpeg:ffmpeg` (`1000:1000`) | Default working directory for media files |
| `/dev/dri` | Optional `--device /dev/dri:/dev/dri` | VAAPI hardware transcoding (pass matching host `render`/`video` GID via `--group-add`) |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=60s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/ffmpeg", "-version"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/ffmpeg-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/ffmpeg:latest

gh attestation verify oci://ghcr.io/dgcosenza/ffmpeg:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/ffmpeg-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/ffmpeg-docker.git
cd ffmpeg-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/ffmpeg:local \
  .

./tests/smoke.sh dgcosenza/ffmpeg:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/ffmpeg-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (FFmpeg):** `GPL-2.0-or-later` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/ffmpeg-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://git.ffmpeg.org/gitweb/ffmpeg.git/blob/HEAD:/LICENSE.md).
