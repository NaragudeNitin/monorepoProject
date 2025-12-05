#!/usr/bin/env bash
set -e
echo "Running melos list from $(pwd)"
melos list || { echo "melos list failed"; exit 1; }
echo "melos list succeeded"
