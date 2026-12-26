#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILDROOT="$ROOT/buildroot"
PATCH="$ROOT/patches/buildroot/0001-fakeroot-1.37.1.1.patch"

if [[ ! -d "$BUILDROOT/.git" && ! -f "$BUILDROOT/.git" ]]; then
    echo "Error: Buildroot submodule is not initialized."
    exit 1
fi

if git -C "$BUILDROOT" apply --reverse --check "$PATCH" >/dev/null 2>&1; then
    echo "Fakeroot patch already applied."
elif git -C "$BUILDROOT" apply --check "$PATCH"; then
    git -C "$BUILDROOT" apply "$PATCH"
    echo "Fakeroot patch applied."
else
    echo "Error: Cannot apply fakeroot patch."
    exit 1
fi
