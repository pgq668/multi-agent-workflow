#!/bin/sh
# 检查四张输入卡与批准记录是否存在
for f in 01-dispatch-card.md 02-agy-work-card.md 03-codex-review-card.md 04-coordinator-card.md 05-approval-record.md; do
  [ -f "templates/$f" ] && echo "OK $f" || echo "MISSING $f"
done
