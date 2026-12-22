#!/usr/bin/env bash
# Points Casks/susun.rb at Susun's latest published release: its version, and its disk images'
# checksums from the release's SHA256SUMS.txt. Changes nothing when the cask is already there.
set -euo pipefail
cd "$(dirname "$0")/.."

repo=susun-tech/susun
cask=Casks/susun.rb

tag=$(gh release view --repo "${repo}" --json tagName --jq .tagName)
version=${tag#v}
[[ ${version} =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
  echo "Not a version: ${tag}" >&2; exit 1
}

sums=$(gh release download "${tag}" --repo "${repo}" --pattern SHA256SUMS.txt --output -)
sum_of()
{
  local sum
  sum=$(awk -v file="susun-${version}-$1.dmg" '$2 == file { print $1 }' <<<"${sums}")
  [[ ${sum} =~ ^[0-9a-f]{64}$ ]] || {
    echo "${tag} has no checksum for its $1 disk image" >&2; exit 1
  }
  echo "${sum}"
}
arm=$(sum_of arm64)
intel=$(sum_of x64)

VERSION=${version} ARM=${arm} INTEL=${intel} perl -pi -e '
  s/^(  version ")[^"]*/$1$ENV{VERSION}/;
  s/(arm:\s+")[0-9a-f]{64}/$1$ENV{ARM}/;
  s/(intel:\s+")[0-9a-f]{64}/$1$ENV{INTEL}/;
' "${cask}"
echo "${cask} is at ${version}"
