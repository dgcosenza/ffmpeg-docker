# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG FFMPEG_VERSION=9.1
ARG FFMPEG_SHA256=1a4d394ae63d190a526cd052eb4415c156b5c5e2df37efab41a7de0b8fde2433

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/ffmpeg-docker"

# ---- Stage 1: compile pure-OSS FFmpeg from verified official release -------
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG FFMPEG_VERSION
ARG FFMPEG_SHA256
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /usr/src/ffmpeg

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        libaom-dev \
        libass-dev \
        libdav1d-dev \
        libfontconfig1-dev \
        libfreetype6-dev \
        libharfbuzz-dev \
        libmp3lame-dev \
        libopus-dev \
        libssl-dev \
        libsvtav1enc-dev \
        libva-dev \
        libvorbis-dev \
        libvpx-dev \
        libwebp-dev \
        libx264-dev \
        libx265-dev \
        nasm \
        pkg-config \
        xz-utils \
        yasm \
        zlib1g-dev; \
    rm -rf /var/lib/apt/lists/*; \
    curl -fsSL --retry 3 "https://ffmpeg.org/releases/ffmpeg-${FFMPEG_VERSION}.tar.xz" -o /tmp/ffmpeg.tar.xz; \
    printf '%s  /tmp/ffmpeg.tar.xz\n' "${FFMPEG_SHA256}" | sha256sum -c -; \
    tar -xJf /tmp/ffmpeg.tar.xz -C /usr/src/ffmpeg --strip-components=1; \
    rm -f /tmp/ffmpeg.tar.xz; \
    ./configure \
        --prefix=/usr/local \
        --disable-debug \
        --disable-doc \
        --disable-ffplay \
        --disable-static \
        --enable-shared \
        --enable-gpl \
        --enable-version3 \
        --enable-openssl \
        --enable-libaom \
        --enable-libass \
        --enable-libdav1d \
        --enable-libfontconfig \
        --enable-libfreetype \
        --enable-libharfbuzz \
        --enable-libmp3lame \
        --enable-libopus \
        --enable-libsvtav1 \
        --enable-libvorbis \
        --enable-libvpx \
        --enable-libwebp \
        --enable-libx264 \
        --enable-libx265 \
        --enable-vaapi; \
    make -j"$(nproc)"; \
    make install DESTDIR=/staging; \
    rm -rf /staging/usr/local/include /staging/usr/local/lib/pkgconfig /staging/usr/local/share/ffmpeg/examples; \
    find /staging/usr/local/bin /staging/usr/local/lib -type f \( -executable -o -name '*.so*' \) -exec strip --strip-unneeded '{}' + 2>/dev/null || true; \
    install -d /staging/usr/share/doc/ffmpeg-notices; \
    install -m 0644 LICENSE.md COPYING.GPLv2 COPYING.GPLv3 COPYING.LGPLv2.1 /staging/usr/share/doc/ffmpeg-notices/

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        libaom3 \
        libass9 \
        libdav1d7 \
        libfontconfig1 \
        libfreetype6 \
        libharfbuzz0b \
        libmp3lame0 \
        libopus0 \
        libssl3t64 \
        libsvtav1enc2 \
        libva-drm2 \
        libva2 \
        libvorbis0a \
        libvorbisenc2 \
        libvpx9 \
        libwebp7 \
        libwebpmux3 \
        libx264-164 \
        libx265-215 \
        tini \
        tzdata \
        zlib1g; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 ffmpeg; \
    useradd --uid 1000 --gid 1000 --home-dir /work --create-home --shell /usr/sbin/nologin ffmpeg

COPY --from=builder /staging/usr/local/ /usr/local/
COPY --from=builder /staging/usr/share/doc/ffmpeg-notices/ /usr/share/doc/ffmpeg-notices/

RUN set -eux; \
    ldconfig; \
    if ldd /usr/local/bin/ffmpeg /usr/local/bin/ffprobe | grep 'not found'; then exit 1; fi; \
    /usr/local/bin/ffmpeg -version; \
    /usr/local/bin/ffprobe -version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG FFMPEG_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

WORKDIR /work
USER ffmpeg

HEALTHCHECK --interval=60s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/ffmpeg", "-version"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/ffmpeg"]
CMD ["-version"]

LABEL org.opencontainers.image.title="FFmpeg 9 OSS (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch pure open-source FFmpeg 9 (x264, x265, VP9, AV1, Opus, VAAPI) compiled from official source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/ffmpeg" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${FFMPEG_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="GPL-2.0-or-later AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.ffmpeg.upstream_version="${FFMPEG_VERSION}"
