#!/bin/bash

# filename with timestamp
FILE="$(head /dev/urandom | tr -dc a-z0-9 | head -c 6).png"
LOCAL="$HOME/Pictures/Screenshots/cdn/$FILE"
REMOTE="ip@user:/media/nvme/sites/cdn/ss/$FILE"
URL="https://YOUR.URL/ss/$FILE"

# take screenshot (area select)
gnome-screenshot -a -f "$LOCAL"

# if user cancelled screenshot, exit
[ ! -f "$LOCAL" ] && exit

# upload
# user and ip should be of the server hosting the site
rsync -az "$LOCAL" user@ip:/media/nvme/sites/cdn/ss/

# copy to clipboard
echo -n "$URL" | xclip -selection clipboard

# optional notification
notify-send "Screenshot uploaded" "$URL"
