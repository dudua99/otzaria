. /root/probe-env.sh
cd $1
flutter pub get --enforce-lockfile > build.log 2>&1 || { echo PUBGET_FAIL >> build.log; }
python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 >> build.log 2>&1
flutter build linux --profile >> build.log 2>&1
echo BUILD_EXIT $? >> build.log
