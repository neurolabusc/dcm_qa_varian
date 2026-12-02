#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
file=b8df6a1c-a466-42fb-9d26-e467cbed8e63.dcm
hash=177d2ea425675af954ca30b035050f3ca10d3f8b2409718a3477d15d9f987611
check() {
    if command -v sha256sum >/dev/null; then sha256sum -c -; else shasum -a 256 -c -; fi
}
if [[ -f "$file" ]]; then
    echo "$hash  $file" | check
    exit
fi
tmp=$(mktemp "./$file.XXXXXX")
trap 'rm -f "$tmp"' EXIT
curl -fLsS --retry 2 -o "$tmp" "https://idc-open-data.s3.us-east-1.amazonaws.com/2503ef7b-2604-404b-8616-092950354a8d/$file"
echo "$hash  $tmp" | check
mv "$tmp" "$file"
