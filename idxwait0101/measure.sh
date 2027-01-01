# usage: measure.sh <tag> [env...]   restore snapshot, add pending keys, run app until the indexing run ends
TAG=$1; shift
D=/root/.local/share/otzaria
find $D -mindepth 1 -maxdepth 1 ! -name books -exec rm -rf {} +
tar -C $D -xf /tmp/w/snap/data.tar
rm -f $D/logs/errors.txt
cp /tmp/w/pending3000.json $D/index/user/otzaria_pending_reindex.json
bash /tmp/w/app.sh $TAG "$@" &
for i in $(seq 1 180); do sleep 10; grep -aq "IDXW END" /tmp/w/out/app-$TAG.log 2>/dev/null && break; done
sleep 5
cp $D/logs/errors.txt /tmp/w/out/errors-$TAG.txt 2>/dev/null; true ## /tmp/w/out/errors-$TAG.txt
pkill -TERM -f "bundle/otzaria$"; sleep 8; pkill -KILL -f "bundle/otzaria$"
echo MEASURE-DONE $TAG >> /tmp/w/out/app-$TAG.log
