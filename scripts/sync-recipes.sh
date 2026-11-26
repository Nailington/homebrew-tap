#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

download_dir=$(mktemp -d)
trap 'rm -rf "$download_dir"' EXIT
mkdir -p "$download_dir/Formula" "$download_dir/Casks"

fetch_recipe() {
  local repo=$1
  local path=$2
  gh api --header 'Accept: application/vnd.github.raw+json' \
    "repos/Nailington/$repo/contents/$path?ref=main" > "$download_dir/$path"
  test -s "$download_dir/$path"
  ruby -c "$download_dir/$path"
}

fetch_recipe sweetpad Formula/sweetpad-nailington.rb
fetch_recipe sim-relay Casks/sim-relay.rb
fetch_recipe Locally-Remote Formula/locally-remote.rb

cp "$download_dir"/Formula/*.rb Formula/
cp "$download_dir"/Casks/*.rb Casks/
