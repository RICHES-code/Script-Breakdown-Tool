#!/bin/bash
# 生成周报Markdown框架
# 用法: bash scripts/weekly-report.sh

# 计算本周日期范围（周一到周日）
# 注意：date 命令在 macOS 和 Linux 上语法不同
if date --version 2>/dev/null | grep -q GNU; then
  # Linux / Git Bash
  WEEKDAY=$(date +%u)
  MON_OFFSET=$((WEEKDAY - 1))
  SUN_OFFSET=$((7 - WEEKDAY))
  MONDAY=$(date -d "-${MON_OFFSET} days" +%Y-%m-%d)
  SUNDAY=$(date -d "+${SUN_OFFSET} days" +%Y-%m-%d)
else
  # macOS
  WEEKDAY=$(date +%u)
  MONDAY=$(date -v-$((WEEKDAY - 1))d +%Y-%m-%d)
  SUNDAY=$(date -v+$((7 - WEEKDAY))d +%Y-%m-%d)
fi

MONTH=$(date +%m)
YEAR=$(date +%Y)
WEEK=$(date +%U)

REPORT_FILE="data/reports/${YEAR}/${MONTH}-weekly.md"

cat > "$REPORT_FILE" << EOF
# ${YEAR}年第${WEEK}周数据周报 (${MONDAY} - ${SUNDAY})

## 概览
- 本周发布：[待填]条
- 总互动：[待填]次（环比 [待填]%）
- 总涨粉：[待填]人（环比 [待填]%）

## 各平台表现
### 公众号
- 本周发布：[待填]条
- 平均阅读：[待填]
- 最佳：[待填]
- 发现：[待填]

### 小红书
- 本周发布：[待填]条
- 平均互动：[待填]
- 最佳：[待填]
- 发现：[待填]

### 抖音
- 本周发布：[待填]条
- 平均播放：[待填]
- 最佳：[待填]
- 发现：[待填]

### B站
- 本周发布：[待填]条
- 平均播放：[待填]
- 最佳：[待填]
- 发现：[待填]

### 微博
- 本周发布：[待填]条
- 平均互动：[待填]
- 最佳：[待填]
- 发现：[待填]

## 关键洞察
1. [待填：发现1 — 数据支撑]
2. [待填：发现2 — 数据支撑]
3. [待填：发现3 — 数据支撑]

## 下周行动项
1. [待填]
2. [待填]
3. [待填]
EOF

echo "✅ 周报框架已创建: ${REPORT_FILE}"
echo "📅 日期范围: ${MONDAY} - ${SUNDAY}"
echo "👉 填入数据或对 Claude 说'分析本周数据'让它来填"
