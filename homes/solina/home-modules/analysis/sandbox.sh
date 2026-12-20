#!/usr/bin/env bash
set -euo pipefail

DEFAULT_ARGS=(
	--die-with-parent
	--proc /proc
	--dev /dev
	--dev-bind-try /dev/dri /dev/dri
	--ro-bind /nix/store /nix/store
	--ro-bind /etc /etc
	--ro-bind /sys /sys
	--ro-bind-try /usr /usr
	--bind /tmp /tmp
	--bind /run /run
)

exec bwrap "${DEFAULT_ARGS[@]}" "$@"

