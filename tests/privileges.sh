#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
if output=$(bash src/whitelister.sh invalid invalid 2>&1); then exit 1; fi
if (( EUID != 0 )); then
  [[ "$output" == "Run this script as root." ]]
else
  [[ "$output" == "The selected CDN is not valid." ]]
fi
