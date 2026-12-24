export PATH=/root/flutter/bin:$PATH
cd /home/user/otzaria && flutter test test/library_update test/migration/database test/empty_library -j 2 -r expanded > /tmp/w/t_br.log 2>&1; echo "rc=$?" >> /tmp/w/t_br.log
cd /tmp/w/base && flutter pub get > /dev/null 2>&1 && flutter test test/library_update test/migration/database test/empty_library -j 2 -r expanded > /tmp/w/t_base.log 2>&1; echo "rc=$?" >> /tmp/w/t_base.log
