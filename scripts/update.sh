#!/usr/bin/env bash
# Moves Casks/tomrade.rb to the newest stable Tomrade, or to its new checksums when that
# release's files were replaced. Does nothing when the cask is right already.
set -euo pipefail

cask="$(cd "$(dirname "$0")/.." && pwd)/Casks/tomrade.rb"
feed="https://download.tomrade.com"
fetch() { curl -fsSL --retry 5 --retry-all-errors "$@"; }

# latest-mac.yml is written last, once a release is published and its files are up.
latest="$(fetch "$feed/latest-mac.yml" | sed -n 's/^version: *//p' | tr -d "'\"\r")"
if [[ ! "$latest" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "latest-mac.yml names no stable version: '$latest'" >&2
  exit 1
fi

current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")"
if [ "$current" != "$latest" ] && [ "$(printf '%s\n' "$current" "$latest" | sort -V | tail -n 1)" = "$current" ]; then
  echo "The cask is at $current, past the newest release, $latest."
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
auth=()
if [ -n "${GH_TOKEN:-}" ]; then auth=(-H "Authorization: Bearer $GH_TOKEN"); fi
fetch ${auth[@]+"${auth[@]}"} -o "$tmp/release.json" "https://api.github.com/repos/haoyuant/tomrade/releases/tags/v$latest"

digest() { jq -r --arg n "Tomrade-$latest-mac-$1.dmg" '.assets[] | select(.name == $n) | .digest' "$tmp/release.json"; }

if [ "$current" = "$latest" ]; then
  arm="$(digest arm64)" intel="$(digest x64)"
  if grep -qF "\"${arm#sha256:}\"" "$cask" && grep -qF "\"${intel#sha256:}\"" "$cask"; then
    echo "The cask is at $current, the newest release."
    exit 0
  fi
fi

# The checksum of what people will download, which must also be what the GitHub release holds.
checksum() {
  local name="Tomrade-$latest-mac-$1.dmg" sum listed
  fetch -o "$tmp/$name" "$feed/$latest/$name"
  sum="$(openssl dgst -sha256 -r "$tmp/$name" | cut -d' ' -f1)"
  listed="$(digest "$1")"
  if [ "sha256:$sum" != "$listed" ]; then
    echo "$name: $feed has sha256:$sum, the GitHub release has ${listed:-none}" >&2
    return 1
  fi
  echo "$sum"
}
arm="$(checksum arm64)"
intel="$(checksum x64)"

sed -e "s/^  version \".*\"/  version \"$latest\"/" \
  -e "s/^\(  sha256 arm: *\)\"[0-9a-f]*\"/\1\"$arm\"/" \
  -e "s/^\( *intel: \)\"[0-9a-f]\{64\}\"/\1\"$intel\"/" "$cask" > "$tmp/cask.rb"
for want in "version \"$latest\"" "$arm" "$intel"; do
  grep -qF "$want" "$tmp/cask.rb" || { echo "The cask's layout changed; $want was not written" >&2; exit 1; }
done
cat "$tmp/cask.rb" > "$cask"
echo "Moved the cask from $current to $latest."
