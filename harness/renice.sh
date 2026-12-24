#!/bin/bash
# renices the search engine's indexing threads of the running otzaria to 19
while ! app=$(pgrep -nx otzaria); do sleep 0.2; done
while [ -d /proc/$app ]; do
  for t in /proc/$app/task/*; do
    case "$(cat $t/comm 2>/dev/null)" in
      thrd-tantivy-*|thread-tantivy-*|otzaria-prepare*|docstore-compre*)
        renice -n ${RENICE:-19} -p ${t##*/} >/dev/null 2>&1 ;;
    esac
  done
  sleep 0.5
done
