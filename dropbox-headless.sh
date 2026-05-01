#!/usr/bin/env bash
set -e
# creates $(pwd)/.dropbox-dist
wget -O - "https://www.dropbox.com/download?plat=lnx.x86_64" | tar xzf -

# python controller script
wget --no-clobber \                # short: -nc
    --output-document dropbox.py \ # short: -O
    --quiet \                      # short: -q
    https://www.dropbox.com/download?dl=packages/dropbox.py

# wget note: if `-nc` and `-q` and the output file exists, return code will be 1.

