. /opt/otzaria-probe-env.sh
export PATH=$HOME/.cargo/bin:$HOME/flutter/bin:$PATH
cd "$1"
flutter pub get --enforce-lockfile >/dev/null 2>&1
python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile
flutter build linux --profile
echo BUILD_EXIT=$?
