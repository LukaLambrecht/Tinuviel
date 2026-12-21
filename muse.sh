#!/usr/bin/bash


# Run Muse in a single command,
# including the activation of the virtual environment


# work from the directory of this script, wherever it is called from
cd "$(dirname "$(readlink -f "$0")")"

# start Muse with the python of the virtual environment
# (calling it directly, instead of sourcing venv-muse/bin/activate,
#  keeps working if the Muse directory is moved, since activate
#  contains the absolute path of the directory it was created in)
# (any arguments are passed on, e.g. ./muse.sh -m web --host all)
exec venv-muse/bin/python muse.py "$@"
