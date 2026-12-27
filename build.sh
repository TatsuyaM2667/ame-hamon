#!/bin/sh
# ame-hamon をビルドする(POSIX sh。Odin dev-2026-11a 以降)
set -eu
cd "$(dirname "$0")"
exec odin build . -out:ame-hamon -o:speed "$@"
