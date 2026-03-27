#!/usr/bin/env bash
set -e
type curl

curl --proto '=https' --tlsv1.2 -sSf https://just.systems/install.sh | bash -s -- --to ~/bin
