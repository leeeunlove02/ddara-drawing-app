#!/usr/bin/env bash
# 응답이 끝날 때 커밋되지 않은 변경사항이 있으면 다음 턴에 어시스턴트가 커밋/푸시를 제안하도록 알림만 남긴다.
# git add/commit/push는 여기서 하지 않는다.
changes="$(git status --porcelain 2>/dev/null)"
if [ -n "$changes" ]; then
  cat <<'EOF'
{"systemMessage":"커밋되지 않은 변경사항이 있습니다. 다른 PC와 동기화하려면 커밋 후 push하세요.","hookSpecificOutput":{"hookEventName":"Stop","additionalContext":"ddara-drawing-app 프로젝트에 커밋되지 않은 변경사항이 있습니다. 사용자에게 커밋 및 push를 제안하세요."}}
EOF
fi
exit 0
