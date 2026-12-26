#!/bin/sh
# Prints the path of bannertool for Windows: devkitPro's when it has one, else version 1.2.0, the one 3ds/bannertool is for
# Linux, downloaded once into the cache of fetch-makerom.sh and checked.
set -e
own=${DEVKITPRO:-/opt/devkitpro}/tools/bin/bannertool.exe
if [ -s "$own" ]; then
    printf '%s\n' "$own"
    exit 0
fi
url=https://github.com/diasurgical/bannertool/releases/download/1.2.0/bannertool.zip
sum=62a20363f7cdebd7a9564beb52dc0ae80838ca35d9f35166d5a632a0844c93d4
if local=$(cygpath -F 28 2>/dev/null) && [ -n "$local" ]; then
    dir=$local/3ds-tools
else
    dir=$HOME/.cache/3ds-tools
fi
exe=$dir/bannertool-1.2.0.exe
good() { [ -s "$1" ] && [ "$(sha256sum "$1" | cut -d' ' -f1)" = "$sum" ]; }
if ! good "$exe"; then
    tmp=$dir/bannertool.tmp
    rm -rf "$tmp"
    mkdir -p "$tmp"
    echo "fetch-bannertool: downloading $url" >&2
    curl -fsSL -o "$tmp/b.zip" "$url" || { echo "fetch-bannertool: download failed" >&2; exit 1; }
    # Windows' own tar reads zip files; a shell may have unzip or bsdtar instead
    (cd "$tmp" && { "${SYSTEMROOT:+$(cygpath -u "$SYSTEMROOT")/System32/tar.exe}" -xf b.zip || unzip -q b.zip || bsdtar -xf b.zip; } >/dev/null 2>&1) || true
    good "$tmp/windows-x86_64/bannertool.exe" || { echo "fetch-bannertool: not the file expected" >&2; rm -rf "$tmp"; exit 1; }
    mv "$tmp/windows-x86_64/bannertool.exe" "$exe"
    rm -rf "$tmp"
    chmod +x "$exe"
fi
printf '%s\n' "$exe"
