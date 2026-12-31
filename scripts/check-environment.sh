#!/usr/bin/env bash
set -euo pipefail

echo "HANOUTY Ads Studio — environment check"
echo

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "Warning: this helper is intended for Linux."
fi

arch="$(uname -m)"
echo "Architecture: ${arch}"
if [[ "${arch}" != "x86_64" ]]; then
  echo "Warning: Bloodshot's documented prebuilt Linux target may require x86_64."
fi

for command_name in git curl bash; do
  if command -v "${command_name}" >/dev/null 2>&1; then
    printf 'OK: %s found at %s\n' "${command_name}" "$(command -v "${command_name}")"
  else
    printf 'MISSING: %s\n' "${command_name}"
  fi
done

echo
echo "This check only verifies basic system tools."
echo "It does not verify Bloodshot installation, renderer support, codecs, or GPU capabilities."
