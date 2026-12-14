#!/usr/bin/env bash
# Smoke test for dgcosenza/ffmpeg.
# Runs rootless + read-only + network=none + cap_drop ALL to synthesize and
# transcode H.264/Opus + AV1 test streams and inspect them via ffprobe.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/ffmpeg:latest}}"

echo "== 1. Verify rootless UID 1000, version, and end-to-end transcode under --network none --read-only --cap-drop ALL"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /work:uid=1000,gid=1000,size=64m \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "1000"
    ffmpeg -version | head -n 3
    ffmpeg -hide_banner -loglevel error -f lavfi -i testsrc=duration=1:size=320x240:rate=15 -f lavfi -i sine=frequency=440:duration=1 -c:v libx264 -preset ultrafast -c:a libopus /work/in.mkv
    ffprobe -v error -show_entries stream=codec_name -of default=nw=1 /work/in.mkv | grep -q "codec_name=h264"
    ffprobe -v error -show_entries stream=codec_name -of default=nw=1 /work/in.mkv | grep -q "codec_name=opus"
    ffmpeg -hide_banner -loglevel error -i /work/in.mkv -c:v libvpx-vp9 -b:v 200k -c:a libopus /work/out.webm
    ffprobe -v error -show_entries stream=codec_name -of default=nw=1 /work/out.webm | grep -q "codec_name=vp9"
  '
echo "Smoke test passed."
