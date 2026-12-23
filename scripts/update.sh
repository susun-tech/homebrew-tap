#!/usr/bin/env bash
# Points one app's cask at its latest published release: `scripts/update.sh susun`. Takes the
# version from the release, and its disk images' checksums from the release's SHA256SUMS.txt.
# Changes nothing when the cask is already there, or when the app has no release yet.
set -euo pipefail
cd "$(dirname "$0")/.."

app=${1:?Say which app: susun or untai}
repo=susun-tech/${app}
cask=Casks/${app}.rb
[[ -f ${cask} ]] || {
  echo "No cask: ${cask}" >&2; exit 1
}

published=$(gh api "repos/${repo}/releases?per_page=100" \
  --jq 'map(select((.draft or .prerelease) | not)) | length')
if [[ ${published} == 0 ]]
then
  echo "${repo} has no published release yet"
  exit 0
fi
tag=$(gh release view --repo "${repo}" --json tagName --jq .tagName)
version=${tag#v}
[[ ${version} =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
  echo "Not a version: ${tag}" >&2; exit 1
}

sums=$(gh release download "${tag}" --repo "${repo}" --pattern SHA256SUMS.txt --output -)
sum_of()
{
  local sum
  sum=$(awk -v file="${app}-${version}-$1.dmg" '$2 == file { print $1 }' <<<"${sums}")
  [[ ${sum} =~ ^[0-9a-f]{64}$ ]] || {
    echo "${tag} has no checksum for its $1 disk image" >&2; exit 1
  }
  echo "${sum}"
}
arm=$(sum_of arm64)
# Only a cask with an Intel checksum has an Intel disk image. An Apple silicon one has one checksum.
intel=
if grep -qE '^ +intel: +"' "${cask}"
then
  intel=$(sum_of x64)
fi

VERSION=${version} ARM=${arm} INTEL=${intel} perl -pi -e '
  s/^(  version ")[^"]*/$1$ENV{VERSION}/;
  s/((?:arm:|^  sha256)\s+")[0-9a-f]{64}/$1$ENV{ARM}/;
  s/(intel:\s+")[0-9a-f]{64}/$1$ENV{INTEL}/;
' "${cask}"
echo "${cask} is at ${version}"
