export PATH=~/flutter/bin:$PATH
cd /tmp/w/app && flutter test -j 1 --no-pub $(cat /tmp/w/related.txt) -r expanded > /tmp/w/suite-branch.log 2>&1
cd /tmp/w/dev && flutter test -j 1 --no-pub $(for f in $(cat /tmp/w/related.txt); do [ -f $f ] && echo $f; done) -r expanded > /tmp/w/suite-dev.log 2>&1
echo done > /tmp/w/suite.done
