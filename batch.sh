#!/usr/bin/env bash
set -eu
root="$(cd "$(dirname "$0")" && pwd)"
"$root/In/fetch.sh"
out="$root/Out"
ref="$root/Ref"
stem="Va_Varian"
mkdir -p "$out"
rm -f "$out/$stem.nii" "$out/$stem.json"
"${1:-${exenam:-dcm2niix}}" -g i --big-endian n -b y -ba y -z n -f '%m_%v' -o "$out" "$root/In"
cmp "$out/$stem.nii" <(gzip -dc "$ref/$stem.nii.gz")
diff -b -I ConversionSoftwareVersion "$ref/$stem.json" "$out/$stem.json"
files=("$out"/*)
[[ ${#files[@]} == 2 ]] || { echo "Unexpected files in $out" >&2; exit 1; }
echo "NIfTI and JSON match Ref"
