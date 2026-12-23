#!/usr/bin/env bash

# Install script for Tinuviel.
# Creates the virtual environment (if needed) and installs/updates all requirements.
# Safe to re-run, e.g. to update yt-dlp.
# Usage: ./install.sh [--recreate]
#   --recreate: delete the existing virtual environment and build it from scratch.

set -euo pipefail

# work from the directory of this script, wherever it is called from
cd "$(dirname "$(readlink -f "$0")")"
VENV=venv-tinuviel

# check system dependency that pip cannot install
if ! ldconfig -p | grep libmpv > /dev/null; then
    echo "ERROR: libmpv not found." >&2
    echo "On Debian/Ubuntu, install it with: sudo apt install libmpv2" >&2
    exit 1
fi

# optionally start from scratch
if [[ "${1:-}" == "--recreate" ]]; then
    echo "Removing existing virtual environment..."
    rm -rf "$VENV"
fi

# create virtual environment if needed
if [[ ! -d "$VENV" ]]; then
    echo "Creating virtual environment in $VENV..."
    python3 -m venv "$VENV"
fi

# install/update requirements
# (via "python -m pip" rather than bin/pip, which contains the absolute
#  path of the directory the venv was created in, so breaks if it is moved)
"$VENV/bin/python" -m pip install --upgrade pip
"$VENV/bin/python" -m pip install --upgrade -r requirements.txt

# check that the deno JavaScript runtime (installed into the virtual
# environment via requirements.txt) works, since yt-dlp needs it for YouTube
# (calling the binary directly is fine: unlike bin/pip, it is not a script
#  with the absolute path of the venv in it)
if ! "$VENV/bin/deno" --version > /dev/null 2>&1; then
    echo "WARNING: the deno JavaScript runtime does not work;" >&2
    echo "         YouTube playback may fail or miss formats." >&2
    echo "         See https://github.com/yt-dlp/yt-dlp/wiki/EJS" >&2
fi

echo "Done. Run ./tinuviel.sh to start Tinuviel."
