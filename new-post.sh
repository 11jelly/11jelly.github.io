#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1

echo "选择栏目："
echo "  1) 学习路线 (roadmap)"
echo "  2) 学习笔记 (notes)"
read -r -p "输入 1 或 2: " choice

case "$choice" in
  1) section="roadmap" ;;
  2) section="notes" ;;
  *) echo "无效选择"; exit 1 ;;
esac

read -r -p "文章标题: " title
read -r -p "一句话简介: " desc
read -r -p "标签（空格分隔，可留空）: " tags

slug=$(date +%Y%m%d-%H%M%S)
file="content/$section/$slug.md"

{
  echo "---"
  echo "title: \"$title\""
  echo "date: $(date +%Y-%m-%d)"
  echo "description: \"$desc\""
  if [ -n "$tags" ]; then
    echo "tags: [$(echo "$tags" | sed 's/ /, /g')]"
  else
    echo "tags: []"
  fi
  echo "---"
  echo ""
  echo "正文写在这里。"
} > "$file"

echo "已创建: $file"
echo "编辑完成后运行 ./deploy.sh 或双击 deploy.bat 即可上线。"
