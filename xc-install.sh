#!/usr/bin/env bash
set -e
type go # fail if go not installed
go install github.com/joerdav/xc/cmd/xc@latest
