#!/usr/bin/env bash
# 세션이 시작될 때 다른 PC에서 먼저 올려둔 변경사항을 받아온다.
git pull 2>&1 || true
exit 0
