#!/bin/bash
# Stop pipeline.sh after v1 so v2 can be compared uncompressed before compressLineContent.
set -uo pipefail
cd /home/user/work/sl; L=/home/user/work/pipeline.log
echo "post start $(date -u +%FT%TZ)"
until grep -q '^=== v2 start' $L; do
  if grep -q '^=== v1 end rc=[1-9]' $L || ! kill -0 2087 2>/dev/null; then echo "v1 failed or pipeline gone"; exit 1; fi
  sleep 20; done
kill 2087; echo "killed pipeline main 2087 at v2 start $(date -u +%FT%TZ)"
grep -q 'v1 db_version=1' $L || { echo "v1 version check missing"; exit 1; }
# wait for the v2 gradle client (in session 2087) to exit
while ps -eo sid,cmd | awk '$1==2087' | grep -q GradleWrapperMain; do sleep 30; done
sleep 5
echo "=== v2 end (observed by post.sh) $(date -u +%FT%TZ)"
sed -n '/^=== v2 start/,$p' $L | grep -q 'BUILD SUCCESSFUL' || { echo "v2 BUILD not successful"; exit 1; }
V=$(sqlite3 build/seforim.db "SELECT value FROM schema_meta WHERE key='db_version'"); echo "v2 db_version=$V"; [ "$V" = 2 ] || exit 1
ls -la build; df -h /
echo "=== cmpdb start $(date -u +%FT%TZ)"
python3 -I /home/user/work/scripts/cmpdb.py build/seforim.db.v1 build/seforim.db /home/user/work/cmp_v1_v2.tsv || exit 1
echo "=== cmpdb end $(date -u +%FT%TZ)"
bash /home/user/work/pipeline.sh patch
