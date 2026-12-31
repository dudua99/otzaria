source /tmp/claude-0/-home-user-otzaria/81958ce4-69b5-5f2a-a756-bc847beee3b6/scratchpad/mem/env.sh
cd /home/user/base
date -u +"run start %T"
xvfb-run -a -s "-screen 0 1600x1000x24" flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem31_test.dart --dart-define=MEM_OUT=/tmp/w/mem31 --dart-define=CYCLES=5 --dart-define=WAIT_MIN=2 2>&1 | grep -vE "^\s*$" | tail -400
date -u +"run end %T"
echo RUN_DONE
