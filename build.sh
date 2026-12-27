#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset BLOOD_DB
revision=897236ddfc0ae5db6ca2a1ac2e8fec4ce52b098c
work=$(mktemp -d)
trap 'rm -r -- "$work"' EXIT
sdk=${BLOOD_WAYLAND:-$PWD/build/sdk}
if [[ -z ${BLOOD_WAYLAND:-} && ! -d $sdk ]]; then
    mkdir -p build
    git clone -q --depth 1 --branch v0.1.3 -c advice.detachedHead=false https://github.com/Levi1Queda/blood-wayland.git "$work/sdk"
    mv -Tn "$work/sdk" "$sdk"
fi
if [[ $(git -C "$sdk" rev-parse HEAD) != "$revision" ]]; then
    echo 'Expected blood-wayland v0.1.3. Set BLOOD_WAYLAND to a checkout of that tag.' >&2
    exit 1
fi
xdg="$(pkg-config --variable=pkgdatadir wayland-protocols)/stable/xdg-shell/xdg-shell.xml"
"$sdk/assemble.sh" "$work/wlgen" "$xdg" protocols/wlr-layer-shell-unstable-v1.xml
cp -r app "$work/app"
echo 'Workspace { members: ["wlgen","app"] }' > "$work/workspace.blood"
out="$PWD/wpet"
cd "$work"
blood pkg lock
if [[ ${1:-} == --test ]]; then
    blood test
    blood check
    blood lint
fi
blood build wpet.main --release -o "$out"
