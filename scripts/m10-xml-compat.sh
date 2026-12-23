#!/bin/sh
# Build outside the published ports tree, using the disposable builder key.
set -eu
[ "${RPD_DISPOSABLE_BUILD:-}" = 1 ]
[ "$(uname -m)" = aarch64 ]
[ -f /.dockerenv ] || [ -f /run/.containerenv ]
if apk info --installed 'so:libxml2.so.2' >/dev/null 2>&1; then
    exit 0
fi
su builder -c "cd $1/toolchains/compat/libxml2-llvm23 && abuild -r"
apk add --no-cache "$REPODEST"/compat/aarch64/libxml2-llvm23-2.13.9-r5.apk
