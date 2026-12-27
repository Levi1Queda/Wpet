#!/usr/bin/env bash
# Present a real frame on a private, software-rendered output.
set -euo pipefail
cd "$(dirname "$0")"
runtime=$(mktemp -d)
trap 'rm -r -- "$runtime"' EXIT
unset DISPLAY WAYLAND_DISPLAY WAYLAND_SOCKET DBUS_SESSION_BUS_ADDRESS
export XDG_RUNTIME_DIR="$runtime" WLR_BACKENDS=headless WLR_HEADLESS_OUTPUTS=1
export WLR_LIBINPUT_NO_DEVICES=1 WLR_RENDERER=pixman
timeout -k 2 12 cage -- "$PWD/wpet" --once --window --midnight | grep -E '^Wpet xdg-shell frame [1-9][0-9]* x [1-9][0-9]*$'
