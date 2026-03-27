#!/usr/bin/env bash

EX_URL='https://github.com/neovim/neovim/releases/download/v0.11.6/nvim-linux-x86_64.tar.gz'
BASEURL='https://github.com/neovim/neovim/releases/'
VERSION='latest/'
X64='nvim-linux-x86_64.tar.gz'
# the 'latest' redirect goes to the page, but seems the version is then still needed.
# would prob want to use github api, but otherwise would want to
# obtain latest version number
# then download that, if not specifying version.

curl -LJO "${EX_URL}"
