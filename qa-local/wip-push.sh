# push /work/qa contents into wip/qa-btn-reader3 under qa-local/
set -e
cd /work/wip
git pull -q --rebase origin wip/qa-btn-reader3 || true
mkdir -p qa-local && cp -r /work/qa/* qa-local/
git add qa-local && git commit -qm "${1:-qa-btn-reader3: scenario and results}" && git push -q origin HEAD:wip/qa-btn-reader3
git log -1 --format=%h
