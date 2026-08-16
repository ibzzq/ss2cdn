#!/bin/bash

FILE="$(head /dev/urandom | tr -dc a-z0-9 | head -c 6).png"

LOCAL="$HOME/Pictures/Screenshots/cdn/$FILE"
REMOTE="ip@user:/media/nvme/sites/cdn/ss/$FILE"
URL="https://YOUR.URL/ss/$FILE"

mkdir -p "$HOME/Pictures/Screenshots/cdn"

flameshot gui --path "$LOCAL"

[ ! -f "$LOCAL" ] && exit

rsync -az "$LOCAL" "$REMOTE"

echo -n "$URL" | xclip -selection clipboard

notify-send "Screenshot uploaded" "$URL"
