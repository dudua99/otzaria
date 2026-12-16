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
dl $G/otzaria/otzaria-library/releases/download/$T/otzaria_release_provenance.json otzaria_release_provenance.json
AN=$(jq -r .asset.name otzaria_release_provenance.json)
dl $G/otzaria/otzaria-library/releases/download/$T/$AN $AN
echo "f8095103421622052ae80e28fd3715679e567a030439f0c450eb530aca2692ff  $AN" | sha256sum -c -
F=fordb-sha256-50e77d9bf9c7f0b3e08ab17f957f99bd73a642c178896be59f2f358d2d183524
dl $G/otzaria/otzaria-library/releases/download/$F/fordb_latest.zip fordb_latest.zip
echo "50e77d9bf9c7f0b3e08ab17f957f99bd73a642c178896be59f2f358d2d183524  fordb_latest.zip" | sha256sum -c -
dl $G/Otzaria/SeforimAcronymizer/releases/download/20261208/acronymizer.db acronymizer.db
echo "1175de57f96ce044a3ff133de6fcf7e8dc2fe2a785e03c9b1210e496455af894  acronymizer.db" | sha256sum -c -
dl $G/Otzaria/SeforimLibrary/releases/download/v42-20261206004418/seforim.db.buildstate.zst seed.buildstate.zst
echo "e0d7e1cee51a52aeecf03c956e5e0e74e19adc17f9fc0833cd75deb505f9d01a  seed.buildstate.zst" | sha256sum -c -
dl $G/Otzaria/SeforimLibrary/releases/download/v43-20261212161059/library_stats.json library_stats.json
echo "f47a2ecd8d378c46dc128d688a5e9d6c1a39365615317bc9d0eadff5a616e1ba  library_stats.json" | sha256sum -c -
mkdir -p sefaria-extract otz-extract
tar --use-compress-program=unzstd -xf sefaria-archive.tar.zst -C sefaria-extract
unzip -q $AN -d otz-extract
echo ALL-DONE
