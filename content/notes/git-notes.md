---
title: "Git 常用命令速查"
date: 2026-12-01
description: "日常推送博客时最常咬到的几个 Git 命令，留一份备忘。"
tags: ["Git", "备忘"]
---

写博客用到最多的几个命令，记在这里免得每次都要搜。

## 第一次把本地项目推到 GitHub

```bash
git init
git add .
git commit -m "init: 博客骨架"
git branch -M main
git remote add origin https://github.com/11jelly/11jelly.github.io.git
git push -u origin main
```

## 之后每次更新文章

```bash
git add .
git commit -m "post: 新文章"
git push
```

## 常用补救

- 提交写错信息：`git commit --amend -m "新信息"`
- 撤销未提交的修改：`git checkout -- 文件名`
- 看当前状态：`git status`
