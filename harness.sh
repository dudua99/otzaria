cd /home/user/otzaria; source /work/env.sh; export LD_LIBRARY_PATH=/work/hlib:$LD_LIBRARY_PATH
rm -rf /work/hidx; tr '\n' '\n' < /work/out/normal-noanim/events.tsv.order > /work/apporder.txt; echo >> /work/apporder.txt
IDX_DB=/work/lib41/seforim.db IDX_DIR=/work/hidx IDX_ECON=${ECON:-0} IDX_ORDER=/work/apporder.txt IDX_OUT=/work/out/harness-apporder${ECON:+-econ}.tsv timeout 3000 flutter test --no-pub test/zz_idx/idx_time_test.dart > /work/harness.log 2>&1
echo EXIT $? >> /work/out/harness-apporder${ECON:+-econ}.tsv
