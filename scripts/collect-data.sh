#!/bin/bash
# 数据录入引导 — 交互式输入内容数据
# 用法: bash scripts/collect-data.sh

echo "📊 内容数据录入"
echo "=================="
echo ""

read -p "日期 (YYYY-MM-DD): " DATE
read -p "平台 (公众号/小红书/抖音/B站/微博): " PLATFORM
read -p "标题: " TITLE
read -p "类型 (图文/短视频/长视频/直播): " TYPE
read -p "曝光量: " EXPOSURE
read -p "播放/阅读量: " VIEWS
read -p "点赞数: " LIKES
read -p "评论数: " COMMENTS
read -p "收藏数: " SAVES
read -p "转发数: " SHARES
read -p "完播率/阅读完成率 (如68%): " COMPLETION
read -p "涨粉数: " FOLLOWERS

# 提取月份
MONTH=$(echo "$DATE" | cut -d'-' -f2)
YEAR=$(echo "$DATE" | cut -d'-' -f1)

# 计算互动率
if [ -n "$VIEWS" ] && [ "$VIEWS" != "0" ]; then
  INTERACTION=$(echo "scale=2; ($LIKES + $COMMENTS + $SAVES + $SHARES) / $VIEWS * 100" | bc 2>/dev/null || echo "N/A")
else
  INTERACTION="N/A"
fi

# 追加到当月数据文件
DATA_FILE="data/raw/${YEAR}/${MONTH}.md"
echo "| ${DATE} | ${PLATFORM} | ${TITLE} | ${TYPE} | ${EXPOSURE} | ${VIEWS} | ${LIKES} | ${COMMENTS} | ${SAVES} | ${SHARES} | ${COMPLETION} | ${FOLLOWERS} | ${INTERACTION}% | |" >> "$DATA_FILE"

echo ""
echo "✅ 数据已追加到 ${DATA_FILE}"
echo "互动率: ${INTERACTION}%"
