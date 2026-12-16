#!/bin/bash
set -e
cd /home/user/work/in
G=https://github.com
dl(){ for i in 1 2 3 4 5; do curl -sSLf --retry 3 -o "$2" "$1" && return 0; sleep $((i*20)); done; return 1; }
dl $G/Otzaria/SefariaExport/releases/download/2026-12-11_03-13-48688316753-1/release_metadata.json release_metadata.json
echo "ac0348571337e826fed0349622406e14e8ecc47e4f681ed89865a1cc674811ea  release_metadata.json" | sha256sum -c -
: > sefaria-archive.tar.zst
jq -r '.archive.parts[] | [.name, (.size|tostring), .sha256] | @tsv' release_metadata.json | while IFS=$'\t' read -r n s h; do
  dl $G/Otzaria/SefariaExport/releases/download/2026-12-11_03-13-48688316753-1/$n part.tmp
  echo "$h  part.tmp" | sha256sum -c -; cat part.tmp >> sefaria-archive.tar.zst; rm part.tmp; done
echo "c52682b906a7d3cd5957faf65467fe104f7f7ad5d5f2ec3e215b52d3682a4e11  sefaria-archive.tar.zst" | sha256sum -c -
T=library-links-48692331114-1-640ae774b3d8
mkdir -p sefaria-extract && tar --use-compress-program=unzstd -xf sefaria-archive.tar.zst -C sefaria-extract && rm sefaria-archive.tar.zst && echo SEF-DONE
