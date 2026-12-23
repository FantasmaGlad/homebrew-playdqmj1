#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "usage: admit-cask.sh <tag>" >&2
  exit 2
fi

root=$(dirname "$(realpath "$0")")/..
tag=$1
images=(playdqmj1-macos-aarch64.dmg playdqmj1-macos-x86_64.dmg)
work=$(mktemp -d)
trap 'rm -rf "${work:?}"' EXIT

"$root/.github/scripts/fetch-release.sh" "$work/release" "$tag" "${images[@]}"
"$root/.github/scripts/admit-release.sh" "$work/release" "$tag" "${images[@]}"
"$root/scripts/write-cask.sh" "$tag" "$work/release" > "$work/cask"
cp "$work/cask" "$root/Casks/playdqmj1.rb"
