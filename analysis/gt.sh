#!/bin/bash
# usage: gt.sh <dir> <log>
cd "$1" && export LC_ALL=C.UTF-8 LANG=C.UTF-8 JAVA_HOME=/home/user/jdk/jdk-25.0.5+8
./gradlew --no-daemon -Porg.gradle.java.installations.paths=$JAVA_HOME -Porg.gradle.java.installations.auto-download=false :sefariasqlite:jvmTest > "$2" 2>&1
echo EXIT $? >> "$2"
