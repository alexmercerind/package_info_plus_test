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
version=$(sed -n 's/^version: *\([^[:space:]]*\).*/\1/p' pubspec.yaml)
grep -F "version=${version%+*} buildNumber=${version#*+}" run.log
