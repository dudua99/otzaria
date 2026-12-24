set -e
export PATH=/opt/flutter/bin:$PATH
D=/tmp/sg/dl; W=/tmp/sg/work; mkdir -p $W

cd /tmp/sg/otzaria_library_updater
for p in 41-42 42-43 43-44; do
  echo "== $p $(date -u +%T)"
  dart run tool/sg_apply.dart $W/inst.db $D/p$p.db $D/p$p.db.zst.manifest.json verify 2>&1 | grep -E "applied|ms stage"
  ls -l $W/inst.db; ls -l $W/inst.db-* 2>/dev/null || true
  python3 /tmp/sg/stats.py $W/inst.db > $W/stats-after-$p.tsv
done
echo CHAINDONE
