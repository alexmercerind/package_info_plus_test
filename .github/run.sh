#!/usr/bin/env bash
flutter run "$@" > run.log 2>&1 < /dev/null &
pid=$!
for _ in $(seq 600); do
  grep -q "buildNumber=" run.log && break
  kill -0 $pid 2> /dev/null || break
  sleep 2
done
kill $pid 2> /dev/null
cat run.log
grep "version=4.2.0 buildNumber=69" run.log
