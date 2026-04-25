#!/bin/bash
# 快捷创建内容草稿
# 用法: bash scripts/new-draft.sh <平台> <标题>
# 示例: bash scripts/new-draft.sh 小红书 "新手入门指南"

PLATFORM="$1"
TITLE="$2"
DATE=$(date +%Y-%m-%d)
FILE="content/drafts/${DATE}-${PLATFORM}-${TITLE}.md"

if [ -z "$PLATFORM" ] || [ -z "$TITLE" ]; then
  echo "用法: bash scripts/new-draft.sh <平台> <标题>"
  echo "示例: bash scripts/new-draft.sh 小红书 新手入门指南"
  exit 1
fi

cat > "$FILE" << EOF
---
状态: 草稿
平台: ${PLATFORM}
类型: [图文/短视频/长视频/直播]
创建日期: ${DATE}
目标发布: [填写目标发布日期]
选题来源: [topics/library.md / topics/hot-now.md / 用户指定]
---

# ${TITLE}

[在此开始写作]

---
## AI生成备注
- 选题来源:
- 参考数据:
- 可优化方向:
EOF

echo "✅ 草稿已创建: ${FILE}"
echo "👉 用编辑器打开并开始写作"
