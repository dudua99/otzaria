. /work/out/env.sh
cd /work/app
OUTD=$1; shift
flutter test integration_test/merge0101_test.dart -d linux --timeout none --dart-define=OUT=$OUTD "$@" > $OUTD/flutter.log 2>&1
echo "exit=$?" >> $OUTD/flutter.log
