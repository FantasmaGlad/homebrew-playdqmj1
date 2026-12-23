#!/usr/bin/env bash
set -euo pipefail

sed -n 's/^  version "\([0-9.]*\)"$/\1/p' "$(dirname "$(realpath "$0")")/../Casks/playdqmj1.rb"
