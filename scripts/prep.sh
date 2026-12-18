W=$1; export FLUTTER_ROOT_DIR=$2
. /home/user/work/scripts/env.sh
cd $W && flutter pub get --enforce-lockfile >/dev/null 2>&1 || flutter pub get 2>&1 | tail -2
if [ -f tool/ci/prepare_native_build_dependencies.py ]; then
  python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile 2>&1 | tail -1 || python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 2>&1 | tail -1
  [ -f build/linux/x64/profile/CMakeCache.txt ] && echo "CMAKE_INSTALL_PREFIX:PATH=$W/build/linux/x64/profile/bundle" >> build/linux/x64/profile/CMakeCache.txt
fi
echo PREP_DONE
