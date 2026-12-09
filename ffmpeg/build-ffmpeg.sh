#!/usr/bin/env bash
# Builds MemoEcho's own small ffmpeg: audio only, LGPL (no GPL or "nonfree" parts, no
# outside libraries), with just what the app asks of it (src/main/audio/convertCache.ts
# and waveform.ts):
#   - read the formats the scanner accepts (m4a, aac, mp3, wav, aiff/aif, flac, caf) with
#     their codecs (AAC, Apple Lossless, MP3, PCM of every kind, FLAC; also Opus and the
#     ADPCM kinds old recorders use, which are small);
#   - write FLAC (the conversion cache) and raw 16-bit sound to a pipe (waveforms).
#
# Usage:  scripts/build-ffmpeg.sh <target> [work folder]
#   target: mac-arm64   (on a Mac with Apple Silicon and the Xcode command line tools)
#           mac-x64     (Intel Macs; on any Mac with the command line tools and nasm)
#           win-x64     (on Linux with mingw-w64 and nasm: cross-built for Windows)
# The finished program goes to resources/ffmpeg/<target>/ in the repository.
# GitHub Actions runs this for both targets (.github/workflows/ffmpeg.yml).
set -euo pipefail

FFMPEG_VERSION=9.0.3
FFMPEG_SHA256=ca9648b3add91f598ae8fecdddc18d8e58adc210efff22fd14a3ed39664aa7da

target="${1:?Usage: scripts/build-ffmpeg.sh mac-arm64|mac-x64|win-x64 [work folder]}"
repo="$(cd "$(dirname "$0")/.." && pwd)"
work="${2:-$repo/.ffmpeg-build}"
out="$repo/resources/ffmpeg/$target"
mkdir -p "$work" "$out"

tarball="$work/ffmpeg-$FFMPEG_VERSION.tar.xz"
if [ ! -f "$tarball" ]; then
  curl -fL --retry 3 -o "$tarball" "https://ffmpeg.org/releases/ffmpeg-$FFMPEG_VERSION.tar.xz"
fi
sum="$( (command -v sha256sum >/dev/null && sha256sum "$tarball" || shasum -a 256 "$tarball") | cut -d' ' -f1)"
if [ "$sum" != "$FFMPEG_SHA256" ]; then
  echo "The downloaded ffmpeg source doesn't match the expected checksum ($sum)." >&2
  exit 1
fi
echo "ffmpeg-$FFMPEG_VERSION.tar.xz sha256 $sum"

src="$work/ffmpeg-$FFMPEG_VERSION-$target"
rm -rf "$src"
mkdir -p "$src"
tar -xJf "$tarball" -C "$src" --strip-components=1
cd "$src"

common=(
  --disable-everything
  --disable-autodetect          # no libraries found on the build computer get pulled in
  --disable-network
  --disable-doc
  --disable-ffplay
  --disable-ffprobe
  --disable-avdevice
  --disable-swscale
  --disable-debug
  --disable-shared
  --enable-static
  --enable-ffmpeg
  --enable-avcodec
  --enable-avformat
  --enable-avfilter
  --enable-swresample
  --enable-protocol=file,pipe
  --enable-demuxer=mov,caf,aiff,wav,w64,mp3,aac,flac
  --enable-parser=aac,mpegaudio,flac,opus
  --enable-decoder=aac,alac,mp3,mp3float,mp2,mp2float,flac,opus,adpcm_ima_qt,adpcm_ima_wav,adpcm_ms,'pcm_*'
  --enable-encoder=flac,pcm_s16le
  --enable-muxer=flac,pcm_s16le          # pcm_s16le is the "-f s16le" output
  --enable-filter=abuffer,abuffersink,aformat,anull,aresample
)

case "$target" in
  mac-arm64)
    # --enable-cross-compile only stops configure running its little test programs: on
    # recent macOS those are sometimes killed (a rebuilt file at the same path loses its
    # signature), and configure would wrongly decide the compiler doesn't work.
    ./configure "${common[@]}" \
      --enable-cross-compile --target-os=darwin --arch=arm64 --cc=clang --enable-pthreads \
      --extra-cflags="-mmacosx-version-min=11.0" --extra-ldflags="-mmacosx-version-min=11.0"
    exe=ffmpeg
    ;;
  mac-x64)
    ./configure "${common[@]}" \
      --enable-cross-compile --target-os=darwin --arch=x86_64 --cc="clang -arch x86_64" --enable-pthreads \
      --extra-cflags="-mmacosx-version-min=11.0" --extra-ldflags="-mmacosx-version-min=11.0"
    exe=ffmpeg
    ;;
  win-x64)
    ./configure "${common[@]}" \
      --arch=x86_64 --target-os=mingw32 --cross-prefix=x86_64-w64-mingw32- --enable-w32threads \
      --extra-ldflags="-static"
    exe=ffmpeg.exe
    ;;
  *)
    echo "Unknown target: $target (use mac-arm64, mac-x64 or win-x64)" >&2
    exit 1
    ;;
esac

make -j"$( (command -v nproc >/dev/null && nproc) || sysctl -n hw.ncpu)"
cp "$exe" "$out/$exe"
case "$target" in
  mac-arm64 | mac-x64) strip "$out/$exe" ;;
  win-x64) x86_64-w64-mingw32-strip "$out/$exe" ;;
esac

# What it was built from and with, for the licence notice (and to check: no --enable-gpl / --enable-nonfree).
{
  echo "ffmpeg $FFMPEG_VERSION, source: https://ffmpeg.org/releases/ffmpeg-$FFMPEG_VERSION.tar.xz (sha256 $sum)"
  echo "Built by scripts/build-ffmpeg.sh $target in the MemoEcho repository."
  echo "configure: $(grep -m1 'FFMPEG_CONFIGURATION' config.h | sed 's/^#define FFMPEG_CONFIGURATION "//; s/"$//')"
} >"$out/BUILD-INFO.txt"
cp COPYING.LGPLv2.1 "$out/COPYING.LGPLv2.1"
ls -l "$out"
