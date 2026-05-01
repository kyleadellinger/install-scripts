#!/usr/bin/env bash
set -e
# creates $(pwd)/.dropbox-dist
wget -O - "https://www.dropbox.com/download?plat=lnx.x86_64" | tar xzf -

# python controller script
# short: -nc  / --no-clobber
# short: -O   / --output-document
# short: -q   / --quiet
wget --no-clobber \
    --output-document dropbox.py \
    --quiet \
    'https://www.dropbox.com/download?dl=packages/dropbox.py'

# wget note: if `-nc` and `-q` and the output file exists, return code will be 1.

