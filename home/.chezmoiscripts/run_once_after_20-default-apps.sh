#!/bin/sh
# Opens videos in mpv.
command -v xdg-mime >/dev/null || exit 0
for type in video/mp4 video/x-matroska video/webm video/quicktime video/x-msvideo video/mpeg; do
  xdg-mime default mpv.desktop "$type"
done
