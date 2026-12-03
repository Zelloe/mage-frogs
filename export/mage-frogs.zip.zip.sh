#!/bin/sh
printf '\033c\033]0;%s\a' mage-frogs
base_path="$(dirname "$(realpath "$0")")"
"$base_path/mage-frogs.zip.zip.x86_64" "$@"
