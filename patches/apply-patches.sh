#!/bin/sh
# Applies patches/*.patch on top of the pristine kernel tree in $1.
# The tree is reset and re-patched only when the patch set changed,
# so repeated builds work. The out/ build directory is kept.
set -e

PATCHES="$(cd "$(dirname "$0")" && pwd)"
SRC="$1"
STAMP="$SRC/.sfos-patches"

SUM="$(cat "$PATCHES"/*.patch | sha256sum | cut -d' ' -f1)"

if [ -f "$STAMP" ] && [ "$(cat "$STAMP")" = "$SUM" ]; then
    echo "Patches already applied"
    exit 0
fi

if git -C "$SRC" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    # Local submodule checkout: reset to pristine, then apply.
    git -C "$SRC" checkout -q -- .
    git -C "$SRC" clean -fdq -e out -e .sfos-patches -e 'arch/*/configs/sfos-*'
    for p in "$PATCHES"/*.patch; do
        echo "Applying $(basename "$p")"
        git -C "$SRC" apply "$p"
    done
else
    # OBS/tar_git source tarball: a pristine tree without .git.
    if [ -f "$STAMP" ]; then
        echo "Tree was patched with a different patch set and is not a git checkout" >&2
        exit 1
    fi
    for p in "$PATCHES"/*.patch; do
        echo "Applying $(basename "$p")"
        patch -d "$SRC" -p1 -s --no-backup-if-mismatch < "$p"
    done
fi

echo "$SUM" > "$STAMP"
