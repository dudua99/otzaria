#!/usr/bin/env bash
# Downloads the real library of one SeforimLibrary release for the action probe,
# checks every SHA-256 against the release's own manifest, and caches the result.
#
#   tool/perf_probe/fetch_real_library.sh [--release v44-20261218123905]
#       [--cache ~/.cache/otzaria-real-library] [--with-index]
#
# Result (in <cache>/<release>/):
#   books/seforim.db      the library DB, exactly as the installer unpacks it
#   books/lexical.db      the morphology dictionary (SeforimMagicIndexer, latest)
#   index/                the prebuilt search index (only with --with-index)
#   READY                 written last; a second call with READY present does nothing
#
# Disk: DB 2.2 GB download + ~7 GB unpacked; index 2.1 GB download + 2.8 GB unpacked.
# The downloaded .zst parts are deleted after a verified unpack.
set -euo pipefail

release=v44-20261218123905
cache="${HOME}/.cache/otzaria-real-library"
with_index=0
while [ $# -gt 0 ]; do
  case "$1" in
    --release) release="$2"; shift 2 ;;
    --cache) cache="$2"; shift 2 ;;
    --with-index) with_index=1; shift ;;
    *) echo "unknown argument: $1" >&2; exit 2 ;;
  esac
done

base="https://github.com/Otzaria/SeforimLibrary/releases/download/${release}"
lexical_url="https://github.com/Otzaria/SeforimMagicIndexer/releases/latest/download/lexical-v2.db"
out="${cache}/${release}"
want="db"
[ "$with_index" = 1 ] && want="db+index"
if [ -f "${out}/READY" ] && grep -qx "$want" "${out}/READY"; then
  echo "cached: ${out}"
  exit 0
fi
mkdir -p "${out}/books" "${out}/download"
cd "${out}/download"

fetch() { for i in 1 2 3 4 5 6 7 8; do curl -sfSL --retry 3 --retry-delay 5 -C - -o "$2.part" "$1" && { mv -f "$2.part" "$2"; return 0; }; sleep 3; done; return 1; }

sha_of() { sha256sum "$1" | cut -d' ' -f1; }

# Downloads every part listed in <archive>.manifest.json, checks each part and the
# joined archive, and leaves the archive in the download directory.
fetch_archive() {
  local archive="$1"
  fetch "${base}/${archive}.manifest.json" "${archive}.manifest.json"
  python3 - "${archive}.manifest.json" > parts.tsv <<'EOF'
import json, sys
m = json.load(open(sys.argv[1]))
print(m["archive"], m["sha256"], sep="\t")
for part in m["parts"]:
    print(part["name"], part["sha256"], sep="\t")
EOF
  local archive_sha
  archive_sha=$(head -1 parts.tsv | cut -f2)
  rm -f "${archive}"
  tail -n +2 parts.tsv | while IFS=$'\t' read -r name sha; do
    if [ ! -f "$name" ] || [ "$(sha_of "$name")" != "$sha" ]; then
      fetch "${base}/${name}" "$name"
    fi
    [ "$(sha_of "$name")" = "$sha" ] || { echo "sha mismatch: $name" >&2; exit 1; }
    cat "$name" >> "${archive}"
    rm -f "$name"
  done
  [ "$(sha_of "${archive}")" = "$archive_sha" ] || { echo "sha mismatch: ${archive}" >&2; exit 1; }
  echo "verified ${archive} ${archive_sha}"
}

if [ ! -f "${out}/books/seforim.db" ]; then
  fetch_archive seforim-schema8.db.zst
  zstd -d -q --long=31 -f seforim-schema8.db.zst -o "${out}/books/seforim.db"
  rm -f seforim-schema8.db.zst
fi
if [ ! -f "${out}/books/lexical.db" ]; then
  fetch "$lexical_url" "${out}/books/lexical.db"
fi
if [ "$with_index" = 1 ] && [ ! -d "${out}/index" ]; then
  fetch_archive otzaria-library-index.tar.zst
  mkdir -p "${out}/index.tmp"
  tar -C "${out}/index.tmp" -I 'zstd --long=31' -xf otzaria-library-index.tar.zst
  rm -f otzaria-library-index.tar.zst
  # The archive holds one top-level "index/" folder: that folder is the index.
  if [ -d "${out}/index.tmp/index" ]; then
    mv "${out}/index.tmp/index" "${out}/index"
    rm -rf "${out}/index.tmp"
  else
    mv "${out}/index.tmp" "${out}/index"
  fi
fi
sha_of "${out}/books/seforim.db" > "${out}/books/seforim.db.sha256"
echo "$want" > "${out}/READY"
echo "ready: ${out}"
