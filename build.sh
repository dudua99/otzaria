source /tmp/claude-0/-home-user-otzaria/81958ce4-69b5-5f2a-a756-bc847beee3b6/scratchpad/mem/env.sh
cd /home/user/base
flutter config --enable-linux-desktop >/dev/null
flutter pub get --enforce-lockfile 2>&1 | tail -2
python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 2>&1 | tail -5
date -u +"build start %T"
flutter build linux --profile 2>&1 | tail -30
date -u +"build end %T"
ls -la build/linux/x64/profile/bundle/ 2>&1 | head
echo BUILD_DONE
