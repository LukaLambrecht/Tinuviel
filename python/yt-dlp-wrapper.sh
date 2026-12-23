#!/bin/sh

# Wrapper that mpv's ytdl hook runs instead of a yt-dlp found on the PATH
# (which may be an outdated system package that no longer works with YouTube).
# It runs the yt-dlp module of the python that runs Tinuviel, i.e. the one in the
# virtual environment, which install.sh keeps up to date.
# TINUVIEL_PYTHON is set by player.py.
exec "${TINUVIEL_PYTHON:-python3}" -m yt_dlp "$@"
